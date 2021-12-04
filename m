From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd fails to update BIOS
Date: Sat, 04 Dec 2021 02:51:23 +0000
Message-ID: <148542.c985953679@nixpkgs.nixlore.dev>
In-Reply-To: <148542@nixpkgs.nixlore.dev>
References: <148542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148542#issuecomment-985953679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of https://github.com/NixOS/nixpkgs/issues/147040

`fwupd-efi` is a dependency of `fwupd` containing EFI stuff, not fwupd built with EFI support so it is expected that it cannot be used as a fwupd replacement.
