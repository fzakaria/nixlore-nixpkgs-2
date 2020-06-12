From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Fri, 12 Jun 2020 03:27:11 +0000
Message-ID: <89453.rc439187089@nixpkgs.nixlore.dev>
In-Reply-To: <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev> <89453.patch.148138e9de76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#discussion_r439187089
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "vend";
> +    rev = "49899829b1e4bcd22ee3ba2d12bc76863196cb03";
> +    sha256 = "1c597wcc6avzpavad3m2dj5vzvqbwrrpb6z7wgff8dc341xr62cj";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/c00w/vend";
> +    description = "A utility which vendors go code including c dependencies.";

nitpick, `description` shouldn't contain periods
```suggestion
    description = "A utility which vendors go code including c dependencies";
```
