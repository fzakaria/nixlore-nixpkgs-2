From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bzip2: add symlink libbz2.so.1.0
Date: Wed, 23 Mar 2022 07:53:49 +0000
Message-ID: <163217.c1076038689@nixpkgs.nixlore.dev>
In-Reply-To: <163217@nixpkgs.nixlore.dev>
References: <163217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163217#issuecomment-1076038689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

╭─[~/git/nixpkgs]─[patch-20*]
╰─ % ls -la /nix/store/441lwasaqcwxahqna9s0xngiqmh1rfkm-bzip2-1.0.6.0.2/lib
.r-xr-xr-x 950 root  1 Jan  1970  libbz2.la*
lrwxrwxrwx  15 root  1 Jan  1970  libbz2.so -> libbz2.so.1.0.6*
lrwxrwxrwx  15 root  1 Jan  1970  libbz2.so.1 -> libbz2.so.1.0.6*
lrwxrwxrwx  15 root  1 Jan  1970  libbz2.so.1.0 -> libbz2.so.1.0.6*
.r-xr-xr-x 79k root  1 Jan  1970  libbz2.so.1.0.6*
