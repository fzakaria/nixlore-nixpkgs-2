From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 23:23:47 +0000
Message-ID: <175128.rc884188652@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884188652
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,127 @@
> [...]
> +To begin the installation, you have to boot your computer from the install drive.
> +
> +1.   Assuming your computer is still running, plug in the install drive
> +and restart your computer.
> +
> +2.   Most computers will allow to select a drive to temporary boot from by
> +pressing a special key, usually `F12`, but sometimes `Esc`
> +or another function key. Refer to the screen or your computer's documentation.

This is not a discrete step, merge down with the next step.
