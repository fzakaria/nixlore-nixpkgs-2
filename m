From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: use cfg.host.pkgs
Date: Fri, 23 Jun 2023 22:49:11 +0000
Message-ID: <238596.c1605080757@nixpkgs.nixlore.dev>
In-Reply-To: <238596@nixpkgs.nixlore.dev>
References: <238596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238596#issuecomment-1605080757
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With #239473 maybe we can eliminate the persistent image altogether?

It's a little more complicated than this. There are multiple and different kinds of persistent images used in the QEMU module. The erofs PR would only lay the groundwork to get rid of one of them (the Nix Store image built with make-disk-image.nix).
