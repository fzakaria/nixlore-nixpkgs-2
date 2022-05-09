From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Mon, 09 May 2022 01:31:49 +0000
Message-ID: <163400.rc867575944@nixpkgs.nixlore.dev>
In-Reply-To: <163400.rc867555769@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.rc867555769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867575944
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
> @@ -0,0 +1,89 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, fetchpatch
> +, ant
> +, openjdk8
> +, postgresqlSupport ? false

I really want to get the software at least properly running though before creating any module if possible.
