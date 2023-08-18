From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mommy: init at 1.2.3
Date: Fri, 18 Aug 2023 22:29:58 +0000
Message-ID: <250034.rc1298902976@nixpkgs.nixlore.dev>
In-Reply-To: <250034.rc1298892056@nixpkgs.nixlore.dev>
References: <250034@nixpkgs.nixlore.dev> <250034.rc1298892056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250034#discussion_r1298902976
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # usage:
> +  # pkgs.mommy.override {
> +  #  mommySettings.sweetie = "catgirl";
> +  # }
> +  #
> +  # $ mommy
> +  # who's my good catgirl~
> +, mommySettings ? null

firefox comes with a similar wrapper ([`extraPerfs`](https://github.com/ckiee/nixpkgs/blob/8584d6f5f83db046413c9c3acfd83d1e47df84bf/pkgs/applications/networking/browsers/firefox/wrapper.nix#L41-L45)), and it's in `mommy`'s spirit to be `nix copy`-able.
