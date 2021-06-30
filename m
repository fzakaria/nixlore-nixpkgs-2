From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] citra 2020-12-07 -> 2021-06-22
Date: Wed, 30 Jun 2021 01:48:16 +0000
Message-ID: <128541.rc661072292@nixpkgs.nixlore.dev>
In-Reply-To: <128541.patch.53de65b2a619@nixpkgs.nixlore.dev>
References: <128541@nixpkgs.nixlore.dev> <128541.patch.53de65b2a619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128541#discussion_r661072292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -2,13 +2,13 @@
>  
>  mkDerivation {
>    pname = "citra";
> -  version = "2020-12-07";
> +  version = "2021-06-22";
>  
>    # Submodules
>    src = fetchgit {

Can you convert this to fetchFromGitHub?
