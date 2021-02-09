From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Tue, 09 Feb 2021 13:56:20 +0000
Message-ID: <98933.rc572902864@nixpkgs.nixlore.dev>
In-Reply-To: <98933.rc572467623@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.rc572467623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r572902864
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/smtp-to-telegram/default.nix b/pkgs/servers/mail/smtp-to-telegram/default.nix
> @@ -0,0 +1,24 @@
> +{ buildGoPackage, fetchFromGitHub, lib }:
> +
> +buildGoPackage rec {
> +  name = "smtp-to-telegram";
> +  rev = "8092fc365b902d160d3e3de6ceb7ca67a17392d0";

Unfortunately, there hasn't been any release recently and the older releases are somewhat behind.
