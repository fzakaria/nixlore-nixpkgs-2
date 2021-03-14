From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 21:15:19 +0000
Message-ID: <116343.rc593962011@nixpkgs.nixlore.dev>
In-Reply-To: <116343.patch.bec3b30b9ede@nixpkgs.nixlore.dev>
References: <116343@nixpkgs.nixlore.dev> <116343.patch.bec3b30b9ede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343#discussion_r593962011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/onlyoffice-bin/default.nix b/pkgs/applications/office/onlyoffice-bin/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "${runtimeLibs}" )
> +  '';
> +
> +  meta = with lib; {
> +    description = "Office suite that combines text, spreadsheet and presentation editors allowing to create, view and edit local documents";
> +    homepage = "https://www.onlyoffice.com/";
> +    platforms = platforms.linux;

I think this is x86_64 only, right?
