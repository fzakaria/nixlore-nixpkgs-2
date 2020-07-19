From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild wrongly(?) thinks systemd-boot is "not installed in ESP"
Date: Sun, 19 Jul 2020 04:20:43 +0000
Message-ID: <93454.c660584430@nixpkgs.nixlore.dev>
In-Reply-To: <93454@nixpkgs.nixlore.dev>
References: <93454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93454#issuecomment-660584430
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, after verifying that it boots correctly with the newly installed `/boot/EFI/systemd/systemd-bootx64.efi`, it should be fine to remove the old gummiboot.
