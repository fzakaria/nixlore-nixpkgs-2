From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open62541: init at 1.3.5
Date: Sun, 23 Apr 2023 22:42:32 +0000
Message-ID: <226146.rc1174663701@nixpkgs.nixlore.dev>
In-Reply-To: <226146.patch.53b4a83f8908@nixpkgs.nixlore.dev>
References: <226146@nixpkgs.nixlore.dev> <226146.patch.53b4a83f8908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226146#discussion_r1174663701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/open62541/default.nix b/pkgs/development/libraries/open62541/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "open62541";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "open62541";
> +    repo = finalAttrs.pname;

same here and in many other places
