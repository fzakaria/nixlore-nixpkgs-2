From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6.0.2 -> 1.0.8
Date: Tue, 12 Jul 2022 14:36:27 +0000
Message-ID: <181198.rc919052637@nixpkgs.nixlore.dev>
In-Reply-To: <181198.patch.527595cc2068@nixpkgs.nixlore.dev>
References: <181198@nixpkgs.nixlore.dev> <181198.patch.527595cc2068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181198#discussion_r919052637
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -10,33 +10,24 @@
> [...]
> -      [
> -        "http://ftp.uni-kl.de/pub/linux/suse"
> -        "ftp://ftp.hs.uni-hamburg.de/pub/mirrors/suse"
> -        "ftp://ftp.mplayerhq.hu/pub/linux/suse"
> -        "http://ftp.suse.com/pub" # the original patched version but slow
> -      ];
> -    sha256 = "sha256-FnhwNy4OHe8d5M6iYCClkxzcB/EHXg0veXwv43ZlxbA=";
> +    url = "https://sourceware.org/pub/bzip2/bzip2-1.0.8.tar.gz";

```suggestion
    url = "https://sourceware.org/pub/bzip2/bzip2-${version}.tar.gz";
```
