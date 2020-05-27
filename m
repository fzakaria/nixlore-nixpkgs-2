From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: fix undeclared xargs dep on echo
Date: Wed, 27 May 2020 23:56:37 +0000
Message-ID: <89063.rc431507935@nixpkgs.nixlore.dev>
In-Reply-To: <89063.patch.488a7d95f71c@nixpkgs.nixlore.dev>
References: <89063@nixpkgs.nixlore.dev> <89063.patch.488a7d95f71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89063#discussion_r431507935
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "16kqz9yz98dasmj70jwf5py7jk558w96w0vgp3zf9xsqk3gzpzn5";
>    };
>  
> +  prePatch = ''

```suggestion
  postPatch = ''
```
