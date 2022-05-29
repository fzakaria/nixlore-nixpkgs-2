From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:22:29 +0000
Message-ID: <175128.rc884325853@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884325853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     Select the USB flash drive (the option usually contains the word "USB").
> +     If you choose the incorrect drive, your computer will likely continue to
> +     boot as normal. In that case restart your compute and pick a different drive.
> +
> +     ::: {.note}
> +     The key to open the boot menu is different across computer brands and even
> +     models. It is usually `F12`, but sometimes `Esc` or
> +     another function key. If you are unsure, look at the POST screen that is

```suggestion
     models. It can be <kbd>F12</kbd>, but also <kbd>Esc</kbd>, <kbd>Enter</kbd> or
     another function key. If you are unsure, look at the POST screen that is
```
