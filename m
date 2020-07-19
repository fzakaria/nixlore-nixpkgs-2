From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Sun, 19 Jul 2020 14:52:45 +0000
Message-ID: <93450.rc456918132@nixpkgs.nixlore.dev>
In-Reply-To: <93450.r451138680@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.r451138680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r456918132
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -228,7 +228,7 @@ in
>        plexpy = 195;
>        grafana = 196;
>        skydns = 197;
> -      # ripple-rest = 198; # unused, removed 2017-08-12
> +      gerbera = 198;

[Do not assign static ids](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md).
