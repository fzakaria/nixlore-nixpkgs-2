From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Fri, 06 Aug 2021 07:35:11 +0000
Message-ID: <132847.rc684015968@nixpkgs.nixlore.dev>
In-Reply-To: <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r684015968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    cp -R * $out/
> +    chmod +x $out/jiri
> +  '';
> +
> +  unpackPhase = ''
> +    mkdir -p $out
> +    unzip -d $out $src
> +  '';

This should be done automatically.
