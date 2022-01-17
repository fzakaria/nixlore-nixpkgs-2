From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Mon, 17 Jan 2022 22:35:06 +0000
Message-ID: <151902.c1014929780@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#issuecomment-1014929780
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For apps which bundle their own outdated electron versions, it's usually possible to use an alternative electron version.

Could consider doing this for apps which stop working with this update.

Example arch build doing this for discord https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=discord_arch_electron
