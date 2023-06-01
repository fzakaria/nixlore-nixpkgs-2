From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 00:09:48 +0000
Message-ID: <234428.rc1212434953@nixpkgs.nixlore.dev>
In-Reply-To: <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.patch.f29a714fa632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1212434953
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/please-cli/default.nix b/pkgs/applications/misc/please-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-rJIR4eMhXL4K9iO7JxnkgWNsICV3hPQb0aobWNuHAG0=";
> +  };
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  installPhase = ''

Missing pre and post hooks.
