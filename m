From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Tue, 05 Mar 2024 13:45:56 +0000
Message-ID: <241989.rc1512850390@nixpkgs.nixlore.dev>
In-Reply-To: <241989.patch.37c7abc96cc6@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.patch.37c7abc96cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1512850390
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jackass/package.nix b/pkgs/by-name/ja/jackass/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "falkTX";
> +    repo = "JackAss";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6mqG4H6iGvDbGnmMeP/vcvSnvUGClZUl06XpKovt50E=";
> +  };
> +
> +  patchPhase = ''

How about just using `postPatch` instead?
