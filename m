From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-based initrd: missing kernel modules for fs with type "auto"
Date: Tue, 06 Jun 2023 14:56:22 +0000
Message-ID: <225352.c1578924519@nixpkgs.nixlore.dev>
In-Reply-To: <225352@nixpkgs.nixlore.dev>
References: <225352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225352#issuecomment-1578924519
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're not explicitly pulling `libblkid` in our systemd package which I definitely a bug and could explain why this is broken
