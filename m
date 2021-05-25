From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dconf2nix: 0.0.7 -> 0.0.8
Date: Tue, 25 May 2021 16:13:01 +0000
Message-ID: <124398.rc638953803@nixpkgs.nixlore.dev>
In-Reply-To: <124398.patch.4ea29081fbbf@nixpkgs.nixlore.dev>
References: <124398@nixpkgs.nixlore.dev> <124398.patch.4ea29081fbbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124398#discussion_r638953803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
> @@ -1,13 +1,13 @@
> [...]
> -  version = "0.0.7";
> +  version = "0.0.8";
>    src = fetchgit {
>      url = "https://github.com/gvolpe/dconf2nix.git";
> -    sha256 = "04p8di1ckv5fkfa61pjg5xp8vcw091lz1kw39lh4w8ks2zjwaha1";
> -    rev = "34c523e920b79208c3b4c0ad371900b0948799f7";
> +    sha256 = "19jk3p0ys3lbqk21lm37a7alkg2vhnmkvcffjqfxrw8p4737hxid";
> +    rev = "6bf3d7d4ca9f553a9e1ba4a70a65640114d230b2";

```suggestion
    rev = "v${version}";
    sha256 = "19jk3p0ys3lbqk21lm37a7alkg2vhnmkvcffjqfxrw8p4737hxid";
```
