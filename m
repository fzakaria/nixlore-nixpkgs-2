From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable native compilation when cross-compiling
Date: Sat, 09 Sep 2023 19:55:37 +0000
Message-ID: <245402.c1712589136@nixpkgs.nixlore.dev>
In-Reply-To: <245402@nixpkgs.nixlore.dev>
References: <245402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245402#issuecomment-1712589136
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Emacs cross-compile?? I am impressed.

Yup! At least, the stock non-customized emacs package works with these changes. I'm also pretty sure one could get custom packages and maybe even native compilation working (that one might need qemu-user hacks or something) with some effort. But that's not gonna be from me :P
