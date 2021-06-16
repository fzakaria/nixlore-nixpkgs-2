From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 18:24:56 +0000
Message-ID: <116181.rc652942901@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc652928050@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc652928050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652942901
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mastodon-archive/default.nix b/pkgs/tools/backup/mastodon-archive/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

Ah right, thanks!
