From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 21:33:44 +0000
Message-ID: <175128.rc884326935@nixpkgs.nixlore.dev>
In-Reply-To: <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.patch.f701bd59860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884326935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     ::: {.tip}
> +     If you don't have a favorite desktop and don't know which one to choose,
> +     you can stick to either GNOME or Plasma. They have a quite different
> +     design, so you should be able to choose which one you like better.
> +     They are both popular choices and well tested on NixOS.
> +     :::
> +
> +6.   You have the option to allow unfree software in the next screen.

Does this include unfree firmware? If not we should likely add a short section for that, too.
