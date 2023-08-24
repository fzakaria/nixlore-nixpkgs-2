From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: set default to 0.16
Date: Thu, 24 Aug 2023 16:32:00 +0000
Message-ID: <245704.rc1304594973@nixpkgs.nixlore.dev>
In-Reply-To: <245704.r1594021563@nixpkgs.nixlore.dev>
References: <245704@nixpkgs.nixlore.dev> <245704.r1594021563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245704#discussion_r1304594973
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywlroots/default.nix b/pkgs/development/python-modules/pywlroots/default.nix
> @@ -9,7 +9,7 @@
>  , pixman
>  , pythonOlder
>  , udev
> -, wlroots
> +, wlroots_0_15

This is inconsistent to the previous changes. I'm fine with either style but IMO it'd be best if we could either use the `wlroots = wlroots_0_x` approach in `all-packages.nix` or this approach here and not mix them. (Not a blocker but would also make reviewing a little bit easier.)
