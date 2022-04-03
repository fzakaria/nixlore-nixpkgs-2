From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Sun, 03 Apr 2022 14:40:47 +0000
Message-ID: <166988.rc841232596@nixpkgs.nixlore.dev>
In-Reply-To: <166988.rc841216366@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.rc841216366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r841232596
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/argononed/default.nix b/pkgs/misc/drivers/argononed/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-3GBEzBh5VuuPh+iZeLBV/7oTX0Zqs8pcvfOXgDt68WQ=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildInputs = [ dtc ];
> +
> +  patchPhase = ''

Thank you!
