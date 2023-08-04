From: "70m6" <70m6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numcpp: init at 2.11.0
Date: Fri, 04 Aug 2023 17:54:37 +0000
Message-ID: <246209.rc1284703045@nixpkgs.nixlore.dev>
In-Reply-To: <246209.rc1279864964@nixpkgs.nixlore.dev>
References: <246209@nixpkgs.nixlore.dev> <246209.rc1279864964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246209#discussion_r1284703045
X-GitHub-Login: 70m6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/numcpp/default.nix b/pkgs/development/libraries/numcpp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dpilger26";
> +    repo = "NumCpp";
> +    rev = "Version_${finalAttrs.version}";
> +    hash = "sha256-IAku1bcaMkawZxpQbvxcS6VX07ogw4UGo1DX2Wa8xwU=";
> +  };
> +
> +  nativeBuildInputs = [cmake gtest python3 eigen opencv];

okay I moved to that
