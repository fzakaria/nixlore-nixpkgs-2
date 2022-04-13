From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Wed, 13 Apr 2022 15:03:54 +0000
Message-ID: <161253.c1098163567@nixpkgs.nixlore.dev>
In-Reply-To: <161253@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#issuecomment-1098163567
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i debugged a bit. Problem was extracting the initrd failing with to much memory for me. Booting via systemd-boot inside the test vm fixed that. But now the backdoor seems to be unable to connect after kexec
