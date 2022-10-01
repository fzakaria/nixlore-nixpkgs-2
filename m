From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Sat, 01 Oct 2022 04:50:10 +0000
Message-ID: <179396.c1264242221@nixpkgs.nixlore.dev>
In-Reply-To: <179396@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#issuecomment-1264242221
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 5.19 fixed the weirdness.
Tests pass, had to temporarily remove ``"zfs"`` from ``nixos/modules/profile/base.nix`` to bypass ZFS not being updated to 5.19 yet.
