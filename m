From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User-mode Linux (UML)
Date: Fri, 30 Oct 2026 16:19:23 +0000
Message-ID: <250692.c6527652531@nixpkgs.nixlore.dev>
In-Reply-To: <250692@nixpkgs.nixlore.dev>
References: <250692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250692#issuecomment-6527652531
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference I let an **agent/LLM** add support for building UML as an extra arch port. See my branch https://github.com/NixOS/nixpkgs/compare/master...lukts30:nixpkgs:codex/user-mode-linux

I also tried and used a bunch of extra stuff besides just the initial UML package. 
Among stuff tested were Rust Modules, vhost-user for net, blk, virtio-fs and also added UML based NixOS Test runner backend besides the existing QEMU and systemd-nspawn ones. See also https://github.com/nixos/nixpkgs/issues/555640

This makes it possible to perform fast NixOS tests with **full kernel module** support when virtualisation extensions are unavailable, e.g. cloud VMs that do not support nested virtualisation.
