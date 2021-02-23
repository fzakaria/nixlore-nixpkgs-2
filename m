From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.2 -> 2.3.1
Date: Tue, 23 Feb 2021 19:57:43 +0000
Message-ID: <103844.rc581346590@nixpkgs.nixlore.dev>
In-Reply-To: <103844.patch.9fd6ee224a16@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev> <103844.patch.9fd6ee224a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844#discussion_r581346590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -51,63 +56,77 @@ let
> [...]
> +    patches = [
> +      (substituteAll {
> +        src = ./fix-paths.patch;
> +        inherit tor obfs4;
> +        inherit (tor) geoip;
> +      })
> +    ];
> +

```suggestion

```
