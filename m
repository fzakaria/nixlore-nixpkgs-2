From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: rework
Date: Wed, 29 Jul 2020 21:36:27 +0000
Message-ID: <93702.rc462604055@nixpkgs.nixlore.dev>
In-Reply-To: <93702.patch.ffd18cc1b19f@nixpkgs.nixlore.dev>
References: <93702@nixpkgs.nixlore.dev> <93702.patch.ffd18cc1b19f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93702#discussion_r462604055
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -49,39 +51,27 @@ in {
> [...]
>          '';
>          description = ''
> -          The USBGuard daemon will load this policy rule set. Modifying it via
> -          the IPC interface won't work if you use this option, since the
> -          contents of this option will be written into the nix-store it will be
> -          read-only.
> +          The USBGuard daemon will load this to load the policy rule set.
> +          Persistent modification it via IPC interface won't work, since

Typo? Missing a word?
