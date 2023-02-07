From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Tue, 07 Feb 2023 14:10:42 +0000
Message-ID: <211991.c1420838536@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1420838536
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah I made a mistake. It will be difficult to push a fix for me before this evening, but if anyone want to fix my mess before that feel free :'( 
Looks like nixpkgs/nixos/modules/system/boot/initrd-ssh.nix should also let the sshd module generate the config instead of duplicating it ?
