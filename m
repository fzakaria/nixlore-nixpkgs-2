From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpio: buggy upstream patch in nixpkgs master
Date: Sat, 25 Sep 2021 11:39:11 +0000
Message-ID: <139399.c927108716@nixpkgs.nixlore.dev>
In-Reply-To: <139399@nixpkgs.nixlore.dev>
References: <139399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139399#issuecomment-927108716
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just fix this in master; the channel isn't going to advance anyway, and I'd rather not ship a known-buggy version of `cpio` by fixing just the cpio used by the kernel.

Is that reasonable?
