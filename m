From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Fri, 29 Mar 2024 13:12:18 +0000
Message-ID: <237873.c2027229786@nixpkgs.nixlore.dev>
In-Reply-To: <237873@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#issuecomment-2027229786
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is fixed in NixOS 23.11. You have to enable the `boot.zfs.removeLinuxDRM` option though: https://search.nixos.org/options?channel=23.11&show=boot.zfs.removeLinuxDRM
