From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mathcomp-abel: init at 1.0.0
Date: Thu, 14 Jan 2021 19:44:32 +0000
Message-ID: <109330.rc557651489@nixpkgs.nixlore.dev>
In-Reply-To: <109330.rc557086800@nixpkgs.nixlore.dev>
References: <109330@nixpkgs.nixlore.dev> <109330.rc557086800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109330#discussion_r557651489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-abel/default.nix b/pkgs/development/coq-modules/mathcomp-abel/default.nix
> @@ -0,0 +1,22 @@
> +{ coq, mkCoqDerivation, mathcomp, mathcomp-real-closed, lib, version ? null }:
> +
> +with lib; mkCoqDerivation {
> +
> +  namePrefix = [ "coq" "mathcomp" ];

Because it can overshadow packages especially when you work with python packages so it is just a good practice to only apply it where it is needed. No idea if there is a document about this. Feel free to search yourself.
