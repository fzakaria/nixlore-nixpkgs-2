From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: follow init param symlinks
Date: Fri, 09 Feb 2024 16:45:03 +0000
Message-ID: <209964.c1936252698@nixpkgs.nixlore.dev>
In-Reply-To: <209964@nixpkgs.nixlore.dev>
References: <209964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209964#issuecomment-1936252698
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to just chroot into `/sysroot` and run `realpath`, rather than writing a custom bash loop?
