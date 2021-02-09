From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.smbclient: init at 1.0.4
Date: Tue, 09 Feb 2021 04:18:28 +0000
Message-ID: <111515.rc572583083@nixpkgs.nixlore.dev>
In-Reply-To: <111515.rc567618685@nixpkgs.nixlore.dev>
References: <111515@nixpkgs.nixlore.dev> <111515.rc567618685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111515#discussion_r572583083
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/smbclient/default.nix b/pkgs/development/php-packages/smbclient/default.nix
> @@ -0,0 +1,13 @@
> +{ buildPecl, lib, pkgs }:

@etu @talyz @Ma27 did we want to switch all the `php` packages and extensions over to this style?
