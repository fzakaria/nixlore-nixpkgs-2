From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Wed, 07 Dec 2022 20:49:29 +0000
Message-ID: <178258.rc1042667511@nixpkgs.nixlore.dev>
In-Reply-To: <178258.rc1041747196@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev> <178258.rc1041747196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#discussion_r1042667511
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poac/default.nix b/pkgs/development/tools/poac/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +  mitamaCppResult = fetchFromGitHub {
> +    owner = "LoliGothick";
> +    repo = "mitama-cpp-result";
> +    rev = "v9.3.0";
> +    sha256 = "sha256-CWYVPpmPIZZTsqXKh+Ft3SlQ4C9yjUof1mJ8Acn5kmM=";
> +  };
> +
> +  ninja = fetchFromGitHub {

@AndersonTorres 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/ninja/default.nix

I need the source code of ninja, but does this provide (keep) the source code?
