From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samtools: 1.10 -> 1.11 , lumpy: 0.3.0 -> 0.3.1
Date: Thu, 29 Oct 2020 12:13:00 +0000
Message-ID: <100814.c718713204@nixpkgs.nixlore.dev>
In-Reply-To: <100814@nixpkgs.nixlore.dev>
References: <100814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100814#issuecomment-718713204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Will work on getting the other packages fixed.

I think you need to rebase this PR and to pull in the other PR.


```
configuring
configure flags: --prefix=/nix/store/g68qf9njbc9zyiwn12y8xg6sw058nkkw-samtools-1.11 --with-htslib=/nix/store/7xwhkjqjindjay9f6qiazmig87dxjc2l-htslib-1.11
/nix/store/q1zjp9grl4w92qalkdqjs2bj5d0pf8ih-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
```

This is what nixpkgs-review logged. You probably need to use patchShebangs.
