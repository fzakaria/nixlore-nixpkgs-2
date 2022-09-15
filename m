From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Thu, 15 Sep 2022 05:29:37 +0000
Message-ID: <190172.rc971539765@nixpkgs.nixlore.dev>
In-Reply-To: <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.patch.0b204f0c2894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r971539765
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freshrss.nix b/nixos/tests/freshrss.nix
> @@ -0,0 +1,18 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {
> +  name = "freshrss";
> +  meta.maintainers = with lib.maintainers; [ etu ];

I'm very happy and honored to see this work going on. I'm looking forward to using the module from upstream and migrating my own usage to this!

But I think you @Stunkymonkey should at least co-maintain the tests with me :wink:
