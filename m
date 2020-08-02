From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `iris` mesa driver segfaults
Date: Sun, 02 Aug 2020 07:59:21 +0000
Message-ID: <94444.c667642658@nixpkgs.nixlore.dev>
In-Reply-To: <94444@nixpkgs.nixlore.dev>
References: <94444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94444#issuecomment-667642658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@suhr: easiest way I know is rebuilding your system against that commit by adding `-I nixpkgs=https://github.com/NixOS/nixpkgs/archive/0c34580.tar.gz` to your `nixos-rebuild` command.  IIRC you don't even need to reboot as the `/run/opengl-driver*` symlinks should get switched on activation.
