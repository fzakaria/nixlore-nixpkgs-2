From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot from pkgsMusl does not boot
Date: Sun, 04 Dec 2022 00:29:03 +0000
Message-ID: <196261.c1336286851@nixpkgs.nixlore.dev>
In-Reply-To: <196261@nixpkgs.nixlore.dev>
References: <196261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196261#issuecomment-1336286851
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Openembedded does not have this problem because they use clang, not gcc.

With a few hacks I could build a systemd-boot from pkgsMusl.pkgsLLVM and this booted without patching out the `fwide-exec-charset`.
