From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php80: 8.0.14 -> 8.0.15
Date: Tue, 15 Feb 2022 11:40:52 +0000
Message-ID: <158560.rc806740907@nixpkgs.nixlore.dev>
In-Reply-To: <158560.rc806738778@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev> <158560.rc806738778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560#discussion_r806740907
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -258,6 +258,7 @@ let
>              # Don't record the configure flags since this causes unnecessary
>              # runtime dependencies
>              ''
> +              set -x

No, I'm trying to debug the issue we have with Darwin M1, see: https://github.com/php/php-src/issues/8101
