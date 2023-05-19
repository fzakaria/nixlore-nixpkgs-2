From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleek: init at 1.3.1
Date: Fri, 19 May 2023 10:54:58 +0000
Message-ID: <225175.rc1198831262@nixpkgs.nixlore.dev>
In-Reply-To: <225175.rc1163242301@nixpkgs.nixlore.dev>
References: <225175@nixpkgs.nixlore.dev> <225175.rc1163242301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225175#discussion_r1198831262
X-GitHub-Login: auroraanna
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

oh, IFD is used because it's converting the JSON to nix and then IFDing that. I don't know how else to specify the package.json though. A lot of other node programs do that.
