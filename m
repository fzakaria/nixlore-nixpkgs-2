From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Tue, 12 Mar 2024 05:11:41 +0000
Message-ID: <241989.rc1520860230@nixpkgs.nixlore.dev>
In-Reply-To: <241989.rc1512850390@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.rc1512850390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1520860230
X-GitHub-Login: PowerUser64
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

Done.
