From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp-to-telegram: init at 2f1167e
Date: Tue, 09 Feb 2021 00:13:23 +0000
Message-ID: <98933.rc572467623@nixpkgs.nixlore.dev>
In-Reply-To: <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
References: <98933@nixpkgs.nixlore.dev> <98933.patch.8e135684a020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98933#discussion_r572467623
X-GitHub-Login: SuperSandro2000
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

Can we fetch a release instead?
