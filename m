From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfcat: init at 0.1.3
Date: Tue, 22 Jun 2021 14:10:22 +0000
Message-ID: <127802.rc656260581@nixpkgs.nixlore.dev>
In-Reply-To: <127802.patch.dc24124ec662@nixpkgs.nixlore.dev>
References: <127802@nixpkgs.nixlore.dev> <127802.patch.dc24124ec662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127802#discussion_r656260581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/elfcat/default.nix b/pkgs/tools/misc/elfcat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ruslashev";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-s56FyRoD2IhgdwEV63jMaB265CodHUlvmrWzmXAmonY=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";

You need to commit this file to make it work :)
