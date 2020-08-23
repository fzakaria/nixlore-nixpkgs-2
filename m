From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: support static compilation
Date: Sun, 23 Aug 2020 00:57:17 +0000
Message-ID: <96014.rc475154560@nixpkgs.nixlore.dev>
In-Reply-To: <96014.rc475136624@nixpkgs.nixlore.dev>
References: <96014@nixpkgs.nixlore.dev> <96014.rc475136624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96014#discussion_r475154560
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -84,6 +85,7 @@ stdenv.mkDerivation rec {
>        url = "https://git.alpinelinux.org/aports/plain/main/lvm2/mlockall-default-config.patch?h=3.7-stable&id=31bd4a8c2dc00ae79a821f6fe0ad2f23e1534f50";
>        sha256 = "1ivbj3sphgf8n1ykfiv5rbw7s8dgnj5jcr9jl2v8cwf28lkacw5l";
>      })
> +    ./no-dynamic.patch

I rewrote the patch to a version I'm much more confident sending upstream. I sent the patch upstream (lvm-devel@ mailiing list but my patch does not show up in the archive (yet?)), I'll keep an eye on it and update according to comments made by upstream.
