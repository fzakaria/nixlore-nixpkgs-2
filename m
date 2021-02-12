From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: 0.36 -> 0.36.1
Date: Fri, 12 Feb 2021 07:49:06 +0000
Message-ID: <112710.rc575038992@nixpkgs.nixlore.dev>
In-Reply-To: <112710.rc574802027@nixpkgs.nixlore.dev>
References: <112710@nixpkgs.nixlore.dev> <112710.rc574802027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112710#discussion_r575038992
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
> @@ -36,17 +36,18 @@ let
> [...]
> +  shards_0_13 = generic {
>      version = "0.12.0";
>      sha256 = "0dginczw1gc5qlb9k4b6ldxzqz8n97jrrnjvj3mm9wcdbc9j6h3c";
> -    crystal = crystal_0_35;
> +    crystal = crystal_0_36;
>    };
>  
> -  shards = shards_0_12;

A right, so v0.11 is the last v1 shards format.
