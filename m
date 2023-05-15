From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed assertions: `security.pam.zfs.enable` requires enabling ZFS
Date: Mon, 15 May 2023 10:32:28 +0000
Message-ID: <232014.c1547605511@nixpkgs.nixlore.dev>
In-Reply-To: <232014@nixpkgs.nixlore.dev>
References: <232014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232014#issuecomment-1547605511
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The assertion](https://github.com/tensor5/nixpkgs/blob/d0f5d41b23cb9fe2ef0ec61059386b494fd54481/nixos/modules/security/pam.nix#L1290) should use the `->` operator, not `&&`.
