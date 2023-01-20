From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Fri, 20 Jan 2023 18:04:50 +0000
Message-ID: <199663.c1398754100@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1398754100
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With similar changes to the systemd-boot module, systemd-boot is not detecting memtest86+'s efi file; so my guess would be the EFI file is somehow not built properly.
