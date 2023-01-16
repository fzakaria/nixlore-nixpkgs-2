From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Mon, 16 Jan 2023 23:52:09 +0000
Message-ID: <211151.c1384678666@nixpkgs.nixlore.dev>
In-Reply-To: <211151@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#issuecomment-1384678666
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ah, yup, it's been failing for a bit now: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.allDrivers.systemd-boot.update.aarch64-linux~~ Nope, builder issue: https://hydra.nixos.org/log/pqdbqljgyhfx59prrfvl8n7hqywvwr0m-nixos-boot-disk.drv

So it's definitely related to this change, somehow.
