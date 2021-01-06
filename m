From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/chrony: add support for Network Time Security (NTS) authentication
Date: Wed, 06 Jan 2021 20:52:06 +0000
Message-ID: <108578.rc552955414@nixpkgs.nixlore.dev>
In-Reply-To: <108578.patch.54778551d602@nixpkgs.nixlore.dev>
References: <108578@nixpkgs.nixlore.dev> <108578.patch.54778551d602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108578#discussion_r552955414
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -39,13 +41,45 @@ in
>          '';
>        };
>  
> +      package = mkOption {

There is only one version of this package in nixpkgs and it has no variants. I don't know that this option provides any value over an overlay.

But then again... some people like that `package` option.
