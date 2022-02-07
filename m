From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] correct license on arm-trusted-firmware due to binary blob, closes #148890
Date: Mon, 07 Feb 2022 21:30:09 +0000
Message-ID: <158309.c1031945345@nixpkgs.nixlore.dev>
In-Reply-To: <158309@nixpkgs.nixlore.dev>
References: <158309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158309#issuecomment-1031945345
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the philosophical change here

It isn't a philosophical _change_; it corrects an oversight to bring licensing in line with longstanding policy.

I was very surprised to find CPU binaries without source code in a nixpkgs package whose license claimed `unfree=false`.  I think most people would be.  Otherwise what's the point?  The current licensing for this package is inconsistent with `pkgs/os-specific/linux/nvidia-x11/default.nix`.
