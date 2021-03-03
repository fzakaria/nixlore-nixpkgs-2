From: "monokrome" <monokrome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add iim
Date: Wed, 03 Mar 2021 21:57:40 +0000
Message-ID: <91657.rc586823354@nixpkgs.nixlore.dev>
In-Reply-To: <91657.rc585205857@nixpkgs.nixlore.dev>
References: <91657@nixpkgs.nixlore.dev> <91657.rc585205857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91657#discussion_r586823354
X-GitHub-Login: monokrome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/iim/default.nix b/pkgs/applications/networking/irc/iim/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, stdenv }:
> +stdenv.mkDerivation {
> +  name = "iim";
> +
> +  src = builtins.fetchGit {

@tomberek What does "added to the inputs at the top" mean here? Apologies for my confusion
