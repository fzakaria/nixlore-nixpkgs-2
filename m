From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add iim
Date: Tue, 02 Mar 2021 02:42:33 +0000
Message-ID: <91657.rc585205857@nixpkgs.nixlore.dev>
In-Reply-To: <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
References: <91657@nixpkgs.nixlore.dev> <91657.patch.bfc46fec84c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91657#discussion_r585205857
X-GitHub-Login: tomberek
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

my mistake, this should be fetchFromGithub (and added to the inputs at the top
