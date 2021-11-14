From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Under QEMU 6.1 sway does not recognize virtio-gpu as a hardware renderer
Date: Sun, 14 Nov 2021 15:13:45 +0000
Message-ID: <144320.c968309377@nixpkgs.nixlore.dev>
In-Reply-To: <144320@nixpkgs.nixlore.dev>
References: <144320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144320#issuecomment-968309377
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is https://gitlab.com/qemu-project/qemu/-/issues/586.  @wkral, does adding "-device virtio-vga-gl" as mentioned in that issue fix the problem for you?
