From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: formatted with nixpkgs-fmt
Date: Sun, 16 Aug 2020 14:21:11 +0000
Message-ID: <95050.rc471118653@nixpkgs.nixlore.dev>
In-Reply-To: <95050.rc471112351@nixpkgs.nixlore.dev>
References: <95050@nixpkgs.nixlore.dev> <95050.rc471112351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95050#discussion_r471118653
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -103,36 +103,40 @@ in
> [...]
> -          name = "example.com";
> -          master = false;
> -          file = "/var/dns/example.com";
> -          masters = ["192.168.0.1"];
> -          slaves = [];
> -          extraConfig = "";
> -        }];
> +        example = literalExample ''

@Ma27 requested it:
https://github.com/NixOS/nixpkgs/pull/95050#discussion_r467759793
