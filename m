From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sat, 28 May 2022 23:20:10 +0000
Message-ID: <175128.rc884188454@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884188454
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,127 @@
> [...]
> +     design, so you should be able to choose which one you like better.
> +     They are both popular choices and well tested on NixOS.
> +     :::
> +
> +6.   You have the option to allow unfree software in the next screen.
> +
> +7.   The easiest setting in the "Partitioning" screen is "Erase disk", which will
> +     delete all data from the selected disk and installs the system on it.

Either

```suggestion
     delete all data from the selected disk, and installs the system on it.
```

or

```suggestion
     delete all data from the selected disk and install the system on it.
```

It depends though on how the sentence is split I guess? I assume the difference is between "delete and install" or "delete, then installs".
