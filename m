From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix macvlan tests
Date: Sun, 26 Jul 2020 10:49:05 +0000
Message-ID: <93893.rc460511278@nixpkgs.nixlore.dev>
In-Reply-To: <93893.rc460509625@nixpkgs.nixlore.dev>
References: <93893@nixpkgs.nixlore.dev> <93893.rc460509625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93893#discussion_r460511278
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -33,13 +33,15 @@ let
>          enable = true;
>          interfaces = map (n: "eth${toString n}") vlanIfs;
>          extraConfig = ''
> +          authoritative;

That pull was only merged 20 hours ago.
