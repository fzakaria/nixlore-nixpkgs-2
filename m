From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Sat, 07 Jan 2023 13:43:57 +0000
Message-ID: <209128.c1374486408@nixpkgs.nixlore.dev>
In-Reply-To: <209128@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#issuecomment-1374486408
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a review of the content of `common` output, I think it's not needed for NixOS and other systemd-based distro. I removed it from `outputsToInstall`. Note that on `master`, it's also not installed by default but `fuse` works fine.
