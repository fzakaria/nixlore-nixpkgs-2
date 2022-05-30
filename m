From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 00:44:09 +0000
Message-ID: <175128.rc884349681@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884326495@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884326495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884349681
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     :::
> +
> +3.   Shortly after selecting the appropriate boot drive, you should be
> +     presented with a menu with different installer options. Leave the default
> +     and wait (or press `Enter` to speed up).
> +
> +4.   The graphical images will start their corresponding desktop environment
> +     and the graphical installer, which can take some time. The minimal images

When letting test people do the install, they where often impatient and thought they have to do something in the black screen before the desktop is shown... so i think this information is essential for people to patiently wait for the desktop to show up! (even if they might not read the manual)
