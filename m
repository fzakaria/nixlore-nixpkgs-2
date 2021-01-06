From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/chrony: add support for Network Time Security (NTS) authentication
Date: Wed, 06 Jan 2021 22:41:48 +0000
Message-ID: <108578.rc553001106@nixpkgs.nixlore.dev>
In-Reply-To: <108578.rc552955414@nixpkgs.nixlore.dev>
References: <108578@nixpkgs.nixlore.dev> <108578.rc552955414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108578#discussion_r553001106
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

Sounds good.

FYI you can always set `chrony = unstable.chrony;` in your overlay!
