From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild wrongly(?) thinks systemd-boot is "not installed in ESP"
Date: Sun, 19 Jul 2020 04:17:02 +0000
Message-ID: <93454.c660584094@nixpkgs.nixlore.dev>
In-Reply-To: <93454@nixpkgs.nixlore.dev>
References: <93454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93454#issuecomment-660584094
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should be able to just run `bootctl install` once to force reinstallation of systemd-boot.

Thanks, I did that and now `nixos-rebuild` no longer complains that `systemd-boot` isn't installed.  Would you recommend additionally removing the old `gummiboot`?
