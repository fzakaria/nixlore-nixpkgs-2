From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Thu, 15 Sep 2022 18:12:38 +0000
Message-ID: <190172.rc972293454@nixpkgs.nixlore.dev>
In-Reply-To: <190172.rc971539765@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev> <190172.rc971539765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#discussion_r972293454
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freshrss.nix b/nixos/tests/freshrss.nix
> @@ -0,0 +1,18 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... }: {
> +  name = "freshrss";
> +  meta.maintainers = with lib.maintainers; [ etu ];

Sure :laughing: I added myself.
Migrating would be rather simple. simply move the `data`-folder to the parent (but remove everything first).
