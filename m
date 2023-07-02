From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Sun, 02 Jul 2023 15:16:11 +0000
Message-ID: <213867.rc1249569045@nixpkgs.nixlore.dev>
In-Reply-To: <213867.patch.46b3a4935dc3@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.patch.46b3a4935dc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1249569045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rotp/default.nix b/pkgs/games/rotp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "remnants-of-the-precursors";
> +  version = "1.04";
> +
> +  src = fetchFromGitHub {
> +    owner = "rayfowler";
> +    repo = "rotp-public";
> +    rev = "e3726fc22c2c44316306c50c79779e3da1c4c140";

great, they have issues disabled so we can't even ask them to tag releases.
