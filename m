From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdogs-sdl: init at 0.11.0
Date: Sat, 10 Apr 2021 04:06:28 +0000
Message-ID: <118949.rc610992225@nixpkgs.nixlore.dev>
In-Reply-To: <118949.patch.10146db6cc69@nixpkgs.nixlore.dev>
References: <118949@nixpkgs.nixlore.dev> <118949.patch.10146db6cc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118949#discussion_r610992225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cdogs-sdl/default.nix b/pkgs/games/cdogs-sdl/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cdogs";
> +  version = "0.11.0";
> +
> +  src = fetchFromGitHub {
> +    repo = "cdogs-sdl";
> +    owner = "cxong";
> +    rev = "${version}";

```suggestion
    rev = version;
```
