From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lambda-rie: init at 1.0
Date: Mon, 22 Mar 2021 21:41:38 +0000
Message-ID: <117259.rc599094359@nixpkgs.nixlore.dev>
In-Reply-To: <117259.rc599032499@nixpkgs.nixlore.dev>
References: <117259@nixpkgs.nixlore.dev> <117259.rc599032499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117259#discussion_r599094359
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-lambda-runtime-interface-emulator/default.nix b/pkgs/tools/admin/aws-lambda-runtime-interface-emulator/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "aws-lambda-runtime-interface-emulator";
> +    rev = "v${version}";
> +    sha256 = "sha256-vbVygZzLlJlxaRF/LIqSJP0gZGyu1wSSdeVjILl/OJE=";
> +  };
> +
> +  vendorSha256 = "sha256-WcvYPGgkrK7Zs5IplAoUTay5ys9LrDJHpRN3ywEdWRM=";
> +
> +  doCheck = false;

done.
