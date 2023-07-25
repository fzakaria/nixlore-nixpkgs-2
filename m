From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Tue, 25 Jul 2023 09:14:32 +0000
Message-ID: <241989.rc1273243787@nixpkgs.nixlore.dev>
In-Reply-To: <241989.r1545000630@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev> <241989.r1545000630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#discussion_r1273243787
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jackass/default.nix b/pkgs/applications/audio/jackass/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "falkTX";
> +    repo = "JackAss";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-6mqG4H6iGvDbGnmMeP/vcvSnvUGClZUl06XpKovt50E=";
> +  };
> +
> +  patchPhase = ''

Missing hooks
