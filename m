From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Simplify generic.nix
Date: Sun, 06 Jun 2021 10:48:57 +0000
Message-ID: <125916.rc646113503@nixpkgs.nixlore.dev>
In-Reply-To: <125916.patch.c0d04fe53ceb@nixpkgs.nixlore.dev>
References: <125916@nixpkgs.nixlore.dev> <125916.patch.c0d04fe53ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125916#discussion_r646113503
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -199,9 +199,9 @@
>  /doc/languages-frameworks/php.section.md @NixOS/php
>  /nixos/tests/php                         @NixOS/php
>  /pkgs/build-support/build-pecl.nix       @NixOS/php
> -/pkgs/development/interpreters/php       @NixOS/php
> +/pkgs/development/interpreters/php       @NixOS/php @jtojnar

Since the issue #124085 seems to be an issue, maybe we should add all the people from the @NixOS/php group to this line, but I would still like to keep the group at the beginning to indicate that the group exists.
