From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypnotix: init at 2.6
Date: Mon, 23 May 2022 06:43:45 +0000
Message-ID: <174080.rc879074420@nixpkgs.nixlore.dev>
In-Reply-To: <174080.patch.a452e0e2642b@nixpkgs.nixlore.dev>
References: <174080@nixpkgs.nixlore.dev> <174080.patch.a452e0e2642b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174080#discussion_r879074420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hypnotix/default.nix b/pkgs/applications/video/hypnotix/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r usr/lib $out
> +    cp -r usr/share $out
> +
> +    glib-compile-schemas $out/share/glib-2.0/schemas

Can't we use the hook here?
