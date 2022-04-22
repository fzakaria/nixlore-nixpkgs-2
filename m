From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-init: Set host id for ZFS
Date: Fri, 22 Apr 2022 18:31:19 +0000
Message-ID: <168965.c1106761029@nixpkgs.nixlore.dev>
In-Reply-To: <168965@nixpkgs.nixlore.dev>
References: <168965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168965#issuecomment-1106761029
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this needed? There already is some code that looks like it is trying to do exactly the same thing:
https://github.com/NixOS/nixpkgs/blob/3f27c0e57f97e3e096b3aeecf958a5f2bbd9477c/nixos/modules/system/boot/stage-1-init.sh#L227-L229 and https://github.com/NixOS/nixpkgs/blob/3f27c0e57f97e3e096b3aeecf958a5f2bbd9477c/nixos/modules/system/boot/stage-1.nix#L337-L345
Can this code be removed now?
