From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 23:30:40 +0000
Message-ID: <175128.rc884189180@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884189180
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,127 @@
> [...]
> +
> +4.   Shortly after selecting the appropriate boot drive, you should be presented
> +with a menu with different Installer options. Leave the default and wait
> +(or press `Enter` to speed up).
> +
> +5.   The graphical images will start the desktop environment and the graphical
> +installer, which can take some time. The minimal images will just have
> +a command line.

```suggestion
installer, which can take some time. The minimal images will boot to
a command line.
```

The usage of *just* here is fine, but I'm proposing this alternate formulation that, I think, better describes what happens.
