From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 12:07:10 +0000
Message-ID: <250435.rc1312945001@nixpkgs.nixlore.dev>
In-Reply-To: <250435.patch.383550ca6937@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.patch.383550ca6937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1312945001
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -8,13 +8,18 @@
> [...]
> +, fmt_9
>  , sqlite
>  , systemd
>  , unbound
>  , zeromq
>  }:
> +let
> +  spdlog' = spdlog.override {

Is upstream aware of this incompatibility?
