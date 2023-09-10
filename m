From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Sun, 10 Sep 2023 20:54:55 +0000
Message-ID: <253548.rc1320859795@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320757223@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320757223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1320859795
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitea,
> +  buildGoModule,
> +  tailwindcss,
> +}:
> +buildGoModule rec {

Readability. It helps separate the blocks of information.
