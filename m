From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: init at 8.0.3
Date: Wed, 17 May 2023 15:11:40 +0000
Message-ID: <230346.rc1196680967@nixpkgs.nixlore.dev>
In-Reply-To: <230346.rc1186755370@nixpkgs.nixlore.dev>
References: <230346@nixpkgs.nixlore.dev> <230346.rc1186755370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230346#discussion_r1196680967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/husky/default.nix b/pkgs/tools/misc/husky/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-KoF2+vikgFyCGjfKeaqkC720UVMuvCIn9ApDPKbudsA=";
> +  };
> +
> +  npmDepsHash = "sha256-u1dndTKvInobva+71yI2vPiwrW9vqzAJ2sDAqT9YJsg=";
> +
> +  meta = with lib; {
> +    description = "Git hooks made easy woof";

nix search for example displays those descriptions and not all terminals can render emojis which would lead to blank boxes or artefacts.
