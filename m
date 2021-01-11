From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oraclejdk8: request bump, 8u261 -> 8u271
Date: Mon, 11 Jan 2021 16:18:06 +0000
Message-ID: <108810.c758061341@nixpkgs.nixlore.dev>
In-Reply-To: <108810@nixpkgs.nixlore.dev>
References: <108810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108810#issuecomment-758061341
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean by "when Oracle comes back online" (?), but here are the hashes I have for the three tarballs that aren't the ARM 64 Hard Float one:

```
[1] [kkini@kkini:/tmp]$ for x in jdk-*.tar.gz ; do nix-prefetch-url file:///tmp/$x ; done
[73.5 MiB DL]
path is '/nix/store/y8a5a7ya3slx1lrf8fl95inknfbz5c1m-jdk-8u271-linux-arm32-vfp-hflt.tar.gz'
04rkqyp7q5gpdpllzv1f2463m33mamxs8ra80na2mvqz4p99g4k1
[136.7 MiB DL]
path is '/nix/store/1a4jkzyzxz8sg5aqhzrnvfghj7f6cnaa-jdk-8u271-linux-i586.tar.gz'
0v9cnymg85cjzqcmyl5hgks2gmd993rhjjr9m3b17l73612mnbcw
[136.5 MiB DL]
path is '/nix/store/g51h2dcwsmb5mahx6h6z7bvbj45n7ijy-jdk-8u271-linux-x64.tar.gz'
0y1c8l5mdwlnlbmislxm1yq44v1l4kk2ql0w9rpmrdivd1m959zb
```
