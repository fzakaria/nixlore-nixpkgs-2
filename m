From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbqn: init at unstable-2021-09-03
Date: Sun, 26 Sep 2021 22:20:18 +0000
Message-ID: <139572.rc716270710@nixpkgs.nixlore.dev>
In-Reply-To: <139572.r763735286@nixpkgs.nixlore.dev>
References: <139572@nixpkgs.nixlore.dev> <139572.r763735286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139572#discussion_r716270710
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dbqn/default.nix b/pkgs/development/interpreters/dbqn/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +let
> +  java = if useNativeImage then graalvm11-ce else jre;
> +  useStdenv = if useNativeImage then stdenv else stdenvNoCC;
> +in
> +
> +useStdenv.mkDerivation {
> +  pname = "dBQN";

Write this in all-lowercase.
