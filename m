From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 00:39:02 +0000
Message-ID: <175128.rc884348810@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884325779@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884325779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884348810
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +To begin the installation, you have to boot your computer from the install drive.
> +
> +1.   Plug in the install drive. Then turn on or restart your computer.
> +
> +2.   Press `F12` (or the appropriate key) to open the boot menu.
> +     Select the USB flash drive (the option usually contains the word "USB").
> +     If you choose the incorrect drive, your computer will likely continue to
> +     boot as normal. In that case restart your compute and pick a different drive.

i think that is a rare case and does not add much useful information. the "likely" says that other things can happen, but they are not relevant to mention here
