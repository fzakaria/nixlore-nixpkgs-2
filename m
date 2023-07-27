From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs installation media seems broken
Date: Thu, 27 Jul 2023 12:15:10 +0000
Message-ID: <243080.c1653497414@nixpkgs.nixlore.dev>
In-Reply-To: <243080@nixpkgs.nixlore.dev>
References: <243080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243080#issuecomment-1653497414
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it in a virtual machine and it is still booting for me

![image](https://github.com/NixOS/nixpkgs/assets/757752/653996d2-1b82-4b86-a17b-a09717e6b77d)

Since it is a minimal configuration template, there should be no graphical environment. Maybe your TTY spawned on a different screen or output?

Does it work by removing both bcachefs specific lines (supportedFilesystems + kernelPackages)? If not than it is at least not bcachefs specific
