From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/molly-brown: init
Date: Sat, 04 Jul 2020 23:01:51 +0000
Message-ID: <92220.rc449812223@nixpkgs.nixlore.dev>
In-Reply-To: <92220.r442635334@nixpkgs.nixlore.dev>
References: <92220@nixpkgs.nixlore.dev> <92220.r442635334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92220#discussion_r449812223
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -345,6 +345,7 @@ in
>        zoneminder = 314;
>        paperless = 315;
>        #mailman = 316;  # removed 2019-08-30
> +      molly-brown = 317;

Don't assign static ids: https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md
