From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: 2021.07 -> 2022.01
Date: Tue, 29 Mar 2022 18:58:50 +0000
Message-ID: <166198.rc837809276@nixpkgs.nixlore.dev>
In-Reply-To: <166198.patch.bbc98dbe08f5@nixpkgs.nixlore.dev>
References: <166198@nixpkgs.nixlore.dev> <166198.patch.bbc98dbe08f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166198#discussion_r837809276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -18,20 +18,26 @@
> [...]
>      rev = version;
> -    sha256 = "0gw8wyp65lpkyfhv3laazz9qypdl8qkp1j7cqp0gv11592a9p5qw";
> +    sha256 = "sha256-ivTua3MLa8akma3MGkhsqwSdwswYX916kywKdlj7TqY=";
> +  };
> +
> +  yices-src = builtins.fetchurl {
> +    url = "https://github.com/B-Lang-org/bsc/releases/download/${version}/yices-src-for-bsc-${version}.tar.gz";
> +    sha256 = "sha256:0w8r509dmzlws265bl3vnvb4lv5a16raj1kn2aw22rs5hlh74bkv";

```suggestion
    sha256 = "0w8r509dmzlws265bl3vnvb4lv5a16raj1kn2aw22rs5hlh74bkv";
```
