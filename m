From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 3.1.0 -> 3.1.1
Date: Thu, 06 Jul 2023 08:19:45 +0000
Message-ID: <241100.rc1254101426@nixpkgs.nixlore.dev>
In-Reply-To: <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
References: <241100@nixpkgs.nixlore.dev> <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241100#discussion_r1254101426
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -1,36 +1,42 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "haampie";
>      repo = "libtree";
> -    rev = "v${version}";
> -    sha256 = "sha256-C5QlQsBL9Als80Tv13ex2XS5Yj50Ht8eDfGYAtnh/HI=";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-q3JtQ9AxoP0ma9K96cC3gf6QmQ1FbS7T7I59qhkwbMk=";

```suggestion
    hash = "sha256-q3JtQ9AxoP0ma9K96cC3gf6QmQ1FbS7T7I59qhkwbMk=";
```
