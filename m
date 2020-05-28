From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: fix undeclared xargs dep on echo
Date: Thu, 28 May 2020 00:06:14 +0000
Message-ID: <89063.rc431510758@nixpkgs.nixlore.dev>
In-Reply-To: <89063.rc431507935@nixpkgs.nixlore.dev>
References: <89063@nixpkgs.nixlore.dev> <89063.rc431507935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89063#discussion_r431510758
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "16kqz9yz98dasmj70jwf5py7jk558w96w0vgp3zf9xsqk3gzpzn5";
>    };
>  
> +  prePatch = ''

the force-pushed change uses postPatch
