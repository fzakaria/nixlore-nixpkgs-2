From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: use udev rules from $lib if present, otherwise $out
Date: Sun, 12 Jul 2020 20:35:22 +0000
Message-ID: <93006.rc453360598@nixpkgs.nixlore.dev>
In-Reply-To: <93006.patch.8b9072ff9f0d@nixpkgs.nixlore.dev>
References: <93006@nixpkgs.nixlore.dev> <93006.patch.8b9072ff9f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93006#discussion_r453360598
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -190,7 +190,7 @@ in
>            <filename><replaceable>pkg</replaceable>/lib/udev/rules.d</filename>
>            will be included.

This documentation should definitely mention that this applies to files from the `lib` or default output.
