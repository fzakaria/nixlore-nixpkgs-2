From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Tue, 16 Nov 2021 21:50:10 +0000
Message-ID: <145458.c970709733@nixpkgs.nixlore.dev>
In-Reply-To: <145458@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#issuecomment-970709733
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be reverted. Upstream says that the maximum version for 2.1.1 is 5.14 and this pull request does not build because https://github.com/Mic92/nixpkgs/blob/86e057aa5b6b44aa20b65ed194ec359e897bd89d/pkgs/os-specific/linux/zfs/default.nix#L19 was not updated.

Updating zfsStable just because it works in your specific configuration could place others' data at risk.
