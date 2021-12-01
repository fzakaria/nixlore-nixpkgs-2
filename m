From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Wed, 01 Dec 2021 20:05:14 +0000
Message-ID: <144761.c984011559@nixpkgs.nixlore.dev>
In-Reply-To: <144761@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#issuecomment-984011559
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, on GCE, I installed Nixos manually with a ZFS root FS. This prevents me from importing directly `google-compute-config.nix` as the root FS is hard-coded to be ext4.

Could there be a simple solution to this issue?

For now, I just copied the file in my `/etc/nixos` to adapt it (also to use systemd-boot with EFI).
