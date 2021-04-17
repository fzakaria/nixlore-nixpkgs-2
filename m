From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdrop: unstable-2020-05-14 -> 0.4.0
Date: Sat, 17 Apr 2021 10:21:51 +0000
Message-ID: <119696.rc615237864@nixpkgs.nixlore.dev>
In-Reply-To: <119696.patch.0c7e16694807@nixpkgs.nixlore.dev>
References: <119696@nixpkgs.nixlore.dev> <119696.patch.0c7e16694807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119696#discussion_r615237864
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tdrop/default.nix b/pkgs/applications/misc/tdrop/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  version = "0.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "noctuid";
>      repo = "tdrop";
> -    rev = "a9f2862515e5c190ac61d394e7fe7e1039871b89";
> -    sha256 = "1zxhihgba33k8byjsracsyhby9qpdngbly6c8hpz3pbsyag5liwc";
> +    rev = "bae687d38584824a61e34f12be0a298d74bcb411";

```suggestion
    rev = version;
```
