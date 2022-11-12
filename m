From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unfs3: 0.9.22 -> 0.10.0
Date: Sat, 12 Nov 2022 14:00:08 +0000
Message-ID: <182309.rc1020764489@nixpkgs.nixlore.dev>
In-Reply-To: <182309.patch.f98b882abcb4@nixpkgs.nixlore.dev>
References: <182309@nixpkgs.nixlore.dev> <182309.patch.f98b882abcb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182309#discussion_r1020764489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
> @@ -1,15 +1,27 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/unfs3/${pname}-${version}.tar.gz";
> -    sha256 = "076zkyqkn56q0a8n3h65n1a68fknk4hrrp6mbhajq5s1wp5248j8";
> +  src = fetchFromGitHub {
> +    owner = "unfs3";
> +    repo = pname;
> +    rev = "c8f2d2cd4529955419bad0e163f88d47ff176b8d";
> +    sha256 = "sha256-5iAriIutBhwyZVS7AG2fnkrHOI7pNAKfYv062Cy0WXw=";

```suggestion
    rev = "refs/tags/unfs-${version}";
    hash = "";
```
