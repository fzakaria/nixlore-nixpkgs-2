From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:20:06 +0000
Message-ID: <175128.rc884325661@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884325661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> -## Booting the system {#sec-installation-booting}
> +## Booting from the install medium {#sec-installation-booting}
> +
> +To begin the installation, you have to boot your computer from the install drive.
> +
> +1.   Plug in the install drive. Then turn on or restart your computer.
> +
> +2.   Press `F12` (or the appropriate key) to open the boot menu.

```suggestion
2.   Open the boot menu by pressing the appropriate key that's shown on your monitor on early boot. If no key is displayed consult your motherboard or system handbook.
```
That key differs widely across many motherboard and laptop manufactures. It could also be F1, F9, F10, Enter or Del.

Probably needs to be deduped with the warning.
