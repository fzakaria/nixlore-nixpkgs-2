From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arch-install-scripts: avoid using setuid wrappers
Date: Sun, 18 Dec 2022 03:40:33 +0000
Message-ID: <206658.c1356655392@nixpkgs.nixlore.dev>
In-Reply-To: <206658@nixpkgs.nixlore.dev>
References: <206658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206658#issuecomment-1356655392
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To use unshare mode before this PR is merged, expose the real mount/umount to the environment, e.g. `nix-shell -p util-linux`.
