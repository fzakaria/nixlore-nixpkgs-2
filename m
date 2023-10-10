From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minetest-mapserver: init at 4.7.0
Date: Tue, 10 Oct 2023 06:48:47 +0000
Message-ID: <259915.rc1351640288@nixpkgs.nixlore.dev>
In-Reply-To: <259915.patch.6b989a018268@nixpkgs.nixlore.dev>
References: <259915@nixpkgs.nixlore.dev> <259915.patch.6b989a018268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259915#discussion_r1351640288
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minetest-mapserver/package.nix b/pkgs/by-name/mi/minetest-mapserver/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule rec {
> +  pname = "minetest-mapserver";
> +  version = "4.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = "mapserver";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
