From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:34:31 +0000
Message-ID: <175128.rc884327011@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884327011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     At the top left you see if the Installer was booted with BIOS or UEFI. If
> +     you know your system supports UEFI and it shows "BIOS", reboot with the
> +     correct option.
> +     :::
> +
> +     ::: {.warning}
> +     Make sure you have selected the correct disk at the top and that no valuable
> +     data is still on the disk!

```suggestion
     data is still on the disk! It will be deleted when formatting the disk.
```
