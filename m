From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Sun, 05 Feb 2023 20:14:59 +0000
Message-ID: <211991.rc1096800539@nixpkgs.nixlore.dev>
In-Reply-To: <211991.patch.e3713941a75a@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev> <211991.patch.e3713941a75a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#discussion_r1096800539
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -124,7 +124,17 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The module `usbmuxd` now has the ability to change the package used by the daemon. In case you're experiencing issues with `usbmuxd` you can try an alternative program like `usbmuxd2`. Available as [services.usbmuxd.package](#opt-services.usbmuxd.package)
>  
> -- A few openssh options have been moved from extraConfig to the new freeform option `settings` and renamed as follow: `services.openssh.kbdInteractiveAuthentication` to `services.openssh.settings.KbdInteractiveAuthentication`, `services.openssh.passwordAuthentication` to `services.openssh.settings.PasswordAuthentication`, `services.openssh.useDns` to `services.openssh.settings.UseDns`, `services.openssh.permitRootLogin` to `services.openssh.settings.PermitRootLogin`, `services.openssh.logLevel` to `services.openssh.settings.LogLevel`.
> +- A few openssh options have been moved from extraConfig to the new freeform option `settings` and renamed as follow:

```suggestion
- A few openssh options have been moved from extraConfig to the new freeform option `settings` and renamed as follows:
```
