From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virsh/qemu: The -accel and "-machine accel=" options are incompatible
Date: Wed, 12 Jan 2022 07:40:33 +0000
Message-ID: <154710.c1010733611@nixpkgs.nixlore.dev>
In-Reply-To: <154710@nixpkgs.nixlore.dev>
References: <154710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154710#issuecomment-1010733611
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be related:

https://listman.redhat.com/archives/libvir-list/2021-January/msg00536.html

Reverting to 5b091d4fbe3 makes virsh/qemu run again.
