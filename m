From: "lowpolyneko" <lowpolyneko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomodeset required on Linux v5.15.99 with i915 graphics
Date: Mon, 13 Mar 2023 02:10:54 +0000
Message-ID: <220909.c1465402422@nixpkgs.nixlore.dev>
In-Reply-To: <220909@nixpkgs.nixlore.dev>
References: <220909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220909#issuecomment-1465402422
X-GitHub-Login: lowpolyneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, updated a T420 today and was unable to boot the 5.15.99 kernel. Other people are reporting [failing to boot on this version aswell w/ i915 graphics](https://gitlab.alpinelinux.org/alpine/aports/-/issues/14704). Looks like `5.15.101` has already been pushed to undo the regression.
