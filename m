From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Simplify generic.nix
Date: Mon, 07 Jun 2021 07:04:00 +0000
Message-ID: <125916.rc646320979@nixpkgs.nixlore.dev>
In-Reply-To: <125916.rc646113503@nixpkgs.nixlore.dev>
References: <125916@nixpkgs.nixlore.dev> <125916.rc646113503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125916#discussion_r646320979
X-GitHub-Login: talyz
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

I agree, but we should probably do that for all the lines, so maybe it fits better in a follow-up PR?
