From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 23:28:15 +0000
Message-ID: <175128.rc884189012@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884189012
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,127 @@
> [...]
> +pressing a special key, usually `F12`, but sometimes `Esc`
> +or another function key. Refer to the screen or your computer's documentation.
> +
> +3.   Press `F12` (or the appropriate key) and select the install drive,
> +usually "USB-HDD" or something containing the word "USB", but the wording may vary.
> +If your computer support BIOS and UEFI boot, choose the UEFI option.
> +If you choose the incorrect drive, your computer will likely continue to boot
> +as normal. Just restart your computer and pick a different drive in that menu.

*Just*?

```suggestion
If you choose the incorrect drive, your computer will likely continue to boot
as normal. In that case restart your computer and pick a different drive in that menu.
```

*Just* is almost always a poor choice when connecting sentences or ideas in docs, IMO. Here it could be understood as passing a judgement that "it's simple, *just* pick the right thing". A more neutral formulation feels better IMO.
