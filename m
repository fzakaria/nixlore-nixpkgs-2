From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: formatted with nixpkgs-fmt
Date: Mon, 10 Aug 2020 08:36:11 +0000
Message-ID: <95050.rc467759793@nixpkgs.nixlore.dev>
In-Reply-To: <95050.patch.5390d4b9468f@nixpkgs.nixlore.dev>
References: <95050@nixpkgs.nixlore.dev> <95050.patch.5390d4b9468f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95050#discussion_r467759793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -125,14 +127,16 @@ in
> [...]
> -          name = "example.com";
> -          master = false;
> -          file = "/var/dns/example.com";
> -          masters = ["192.168.0.1"];
> -          slaves = [];
> -          extraConfig = "";
> -        }];
> +        example = [

while you're at it - please use `literalExample` here for better formatting in the manual.
