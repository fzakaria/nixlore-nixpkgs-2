From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/zinputrc points to non-existant store path
Date: Sat, 07 Aug 2021 18:27:41 +0000
Message-ID: <132732.c894689917@nixpkgs.nixlore.dev>
In-Reply-To: <132732@nixpkgs.nixlore.dev>
References: <132732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132732#issuecomment-894689917
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce any longer on current nixos-unstable:
```
~/wo…/git/nixos-config  ls -la /etc/static/zinputrc
lrwxrwxrwx 1 root root 56  1. Jan 1970  /etc/static/zinputrc -> /nix/store/g2lymh7i1i5ypandcnzb2yv70yakq1a1-etc-zinputrc
```
Closing.
