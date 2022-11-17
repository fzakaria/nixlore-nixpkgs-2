From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dbus: Clean up
Date: Thu, 17 Nov 2022 21:34:07 +0000
Message-ID: <201647.rc1025754429@nixpkgs.nixlore.dev>
In-Reply-To: <201647.rc1025569917@nixpkgs.nixlore.dev>
References: <201647@nixpkgs.nixlore.dev> <201647.rc1025569917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201647#discussion_r1025754429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -65,31 +63,13 @@ in
>          '';
>          default = "disabled";
>        };
> -
> -      socketActivated = mkOption {

Yes, that was used in the past: https://github.com/NixOS/nixpkgs/commit/f292a27f442d10de4827800d064a3a8c64d05cee
Then it was switched to the custom one: https://github.com/NixOS/nixpkgs/commit/94819fdb5f0b624fd4e8233a064c0eaa1479c170

Either way, the removal has been notified for a sufficient time now.
