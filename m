From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: 2.3.2 -> unstable-20201006
Date: Tue, 06 Oct 2020 19:46:48 +0000
Message-ID: <99893.rc500553785@nixpkgs.nixlore.dev>
In-Reply-To: <99893.patch.1f7cf9629180@nixpkgs.nixlore.dev>
References: <99893@nixpkgs.nixlore.dev> <99893.patch.1f7cf9629180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99893#discussion_r500553785
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/amule/default.nix b/pkgs/tools/networking/p2p/amule/default.nix
> @@ -15,23 +15,10 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "amule-project";
>      repo = "amule";
> -    rev = version;

If you want to change to an unstable version, the convention is to set `version` to `unstable-<date-of-the-commit>` to indicate that.

Have you tried just adding the necessary commit as a patch instead?
