From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torbrowser: 11.0 -> 11.0.2
Date: Fri, 10 Dec 2021 04:58:47 +0000
Message-ID: <149985.rc766338716@nixpkgs.nixlore.dev>
In-Reply-To: <149985.patch.a4a54a658e24@nixpkgs.nixlore.dev>
References: <149985@nixpkgs.nixlore.dev> <149985.patch.a4a54a658e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149985#discussion_r766338716
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -97,15 +97,16 @@ let
> [...]
>      i686-linux = fetchurl {
>        urls = [
>          "https://dist.torproject.org/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
>          "https://tor.eff.org/dist/torbrowser/${version}/tor-browser-linux32-${version}_${lang}.tar.xz"
>        ];
> -      sha256 = "07v1ca66a69jl238qdq81mw654yffrcyq685y4rvv8xvx11fnzzp";
> +      # TODO
> +      sha256 = "1111111111111111111111111111111111111111111111111111";

```bash
$ nix-prefetch-url "https://dist.torproject.org/torbrowser/11.0.2/tor-browser-linux32-11.0.2_en-US.tar.xz"
path is '/nix/store/6qi7j2i0wv9n1dhczzqbn77k5raw67i4-tor-browser-linux32-11.0.2_en-US.tar.xz'
1blp4z9rmnnsvl3bk0ajdccvpzfshnpyijjfiqb9ma02qw2z0gff
```
```suggestion
      sha256 = "1blp4z9rmnnsvl3bk0ajdccvpzfshnpyijjfiqb9ma02qw2z0gff";
```
