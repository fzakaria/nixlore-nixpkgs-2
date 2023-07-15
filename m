From: "martin-braun" <martin-braun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild wrongly(?) thinks systemd-boot is "not installed in ESP"
Date: Sat, 15 Jul 2023 11:13:22 +0000
Message-ID: <93454.c1636737989@nixpkgs.nixlore.dev>
In-Reply-To: <93454@nixpkgs.nixlore.dev>
References: <93454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93454#issuecomment-1636737989
X-GitHub-Login: martin-braun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for anyone finding this after manually installing any firmware across systems, you have to remount `/boot` or you will get this error.
