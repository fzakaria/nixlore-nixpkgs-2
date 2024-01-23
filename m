From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 23 Jan 2024 20:30:19 +0000
Message-ID: <216245.rc1463956359@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1463703832@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1463703832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1463956359
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "howdy";
> +  version = "unstable-2023-09-14";
> +
> +  src = fetchFromGitHub {
> +    owner = "boltgolt";
> +    repo = "howdy";
> +    rev = "95df4d2d48d772d88ad1a8f2be290ce38752bdd4";

Seems to work after rebuilding and rebooting, even after suspending/resuming. But it's too early to tell whether it's completely fixed.
