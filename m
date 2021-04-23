From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: remove separate ipfs-init systemd unit
Date: Fri, 23 Apr 2021 08:04:34 +0000
Message-ID: <120254.c825477183@nixpkgs.nixlore.dev>
In-Reply-To: <120254@nixpkgs.nixlore.dev>
References: <120254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120254#issuecomment-825477183
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know. There used to be some code for auto migration but it was removed, perhaps because it wasn't working. See 74ff433320a6363a3a7e1fff5ac38a13fc737d94 for example.
I always did the migration manually with a command like `nix shell nixpkgs#ipfs-migrator --command sudo -u ipfs IPFS_PATH=/path/to/ipfs/repo fs-repo-migrations`
