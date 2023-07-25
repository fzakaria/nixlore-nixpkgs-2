From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fanout: init fanout oneshot module
Date: Tue, 25 Jul 2023 00:54:29 +0000
Message-ID: <245246.rc1272888375@nixpkgs.nixlore.dev>
In-Reply-To: <245246.patch.9c0cb4e5140b@nixpkgs.nixlore.dev>
References: <245246@nixpkgs.nixlore.dev> <245246.patch.9c0cb4e5140b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245246#discussion_r1272888375
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -262,6 +262,7 @@ in {
>    fail2ban = handleTest ./fail2ban.nix { };
>    fakeroute = handleTest ./fakeroute.nix {};
>    fancontrol = handleTest ./fancontrol.nix {};
> +  fanout = handleTest ./fanout.nix {};

Split the tests in a separate commit.
