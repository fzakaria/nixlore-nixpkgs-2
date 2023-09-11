From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Mon, 11 Sep 2023 13:13:08 +0000
Message-ID: <253548.rc1321531897@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320757223@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320757223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1321531897
X-GitHub-Login: quantenzitrone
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

i don't see the necessity for that in a 30 line long file
indentation and syntax highlighting do the job
