From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Sat, 16 Apr 2022 21:20:44 +0000
Message-ID: <168199.c1100756460@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1100756460
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@a-m-joseph Thanks for clarifying!

The files are there:
```console
$ aws s3 ls s3://nixpkgs-tarballs/stdenv-linux/powerpc64le/49a83445c28c4ffb8a1a90a1f68e6150ea48893b/
2022-04-16 14:17:30   22964768 bootstrap-tools.tar.xz
2022-04-16 14:17:30     299176 busybox
```

I've verified that the hashes match the ones you've given me. You should be all set.

Sorry for the wait :)
