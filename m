From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Wed, 12 Apr 2023 21:00:02 +0000
Message-ID: <225175.rc1164649078@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1163242301@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1163242301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1164649078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/sleek/default.nix b/pkgs/applications/office/sleek/default.nix
> @@ -0,0 +1,71 @@
> +{ mkYarnPackage
> +, fetchFromGitHub
> +, electron_18
> +, wrapGAppsHook
> +, lib
> +}:
> +
> +mkYarnPackage rec {

I think that is triggering IFD which is forbidden in nixpkgs
