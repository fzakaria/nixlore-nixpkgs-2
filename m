From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgoban: init at 3.5.23
Date: Thu, 15 Jul 2021 17:05:40 +0000
Message-ID: <130285.rc670656164@nixpkgs.nixlore.dev>
In-Reply-To: <130285.patch.ab4b1f87fd7e@nixpkgs.nixlore.dev>
References: <130285@nixpkgs.nixlore.dev> <130285.patch.ab4b1f87fd7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130285#discussion_r670656164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cgoban/default.nix b/pkgs/games/cgoban/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  cgoban_jar = stdenv.mkDerivation rec {
> +    pname = "cgoban_jar";
> +    version = ver;
> +
> +    src = fetchurl {
> +      url = "http://files.gokgs.com/javaBin/cgoban.jar";
> +      hash = "sha256:${hash}";

```suggestion
      sha256 = "0srw1hqr9prgr9dagfbh2j6p9ivaj40kdpyhs6zjkg7lhnnrrrcv" ;
```
