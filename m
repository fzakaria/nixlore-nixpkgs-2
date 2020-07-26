From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix macvlan tests
Date: Sun, 26 Jul 2020 11:01:08 +0000
Message-ID: <93893.rc460512414@nixpkgs.nixlore.dev>
In-Reply-To: <93893.rc460509625@nixpkgs.nixlore.dev>
References: <93893@nixpkgs.nixlore.dev> <93893.rc460509625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93893#discussion_r460512414
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -33,13 +33,15 @@ let
>          enable = true;
>          interfaces = map (n: "eth${toString n}") vlanIfs;
>          extraConfig = ''
> +          authoritative;

Yeah, but I only started working on this ~4 hours ago using then-current master.
