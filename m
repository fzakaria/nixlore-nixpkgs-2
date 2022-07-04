From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.5.0 -> 4.2.1
Date: Mon, 04 Jul 2022 13:50:26 +0000
Message-ID: <179711.rc913025435@nixpkgs.nixlore.dev>
In-Reply-To: <179711.patch.4e434dc70094@nixpkgs.nixlore.dev>
References: <179711@nixpkgs.nixlore.dev> <179711.patch.4e434dc70094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179711#discussion_r913025435
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14175,7 +14175,6 @@ with pkgs;
>      coursier = coursier.override { jre = jdk8; };
>    };
>  
> -  metal = callPackage ../development/libraries/metal { };

Please also add a throw message in `pkgs/top-level/aliases.nix`
