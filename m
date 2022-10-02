From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: 2.0.1 -> 2.2.2
Date: Sun, 02 Oct 2022 22:31:34 +0000
Message-ID: <193793.rc985306398@nixpkgs.nixlore.dev>
In-Reply-To: <193793.patch.90b6f0d20a6e@nixpkgs.nixlore.dev>
References: <193793@nixpkgs.nixlore.dev> <193793.patch.90b6f0d20a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193793#discussion_r985306398
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kooha/default.nix b/pkgs/applications/video/kooha/default.nix
> @@ -4,74 +4,62 @@
> [...]
> -, wrapGAppsHook
> +, wrapGAppsHook4
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "kooha";
> -  version = "2.0.1";
> +  version = "2.2.0";

```suggestion
  version = "2.2.1";
```
