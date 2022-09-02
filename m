From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auth0-cli: init at 0.11.10
Date: Fri, 02 Sep 2022 08:38:42 +0000
Message-ID: <189335.rc961438511@nixpkgs.nixlore.dev>
In-Reply-To: <189335.patch.ba5e017463b2@nixpkgs.nixlore.dev>
References: <189335@nixpkgs.nixlore.dev> <189335.patch.ba5e017463b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189335#discussion_r961438511
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/auth0-cli/default.nix b/pkgs/tools/admin/auth0-cli/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "auth0";
> +    repo = "auth0-cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-1/T2hpSNamorWFuaSBoLsGpe9I06HGew9S3yJsDLmLQ=";
> +  };
> +
> +  vendorSha256 = "sha256-d9ZwK/LAZGgeagGsg3bGYnVykfQcCLUex0pe/PUCtkA=";

```suggestion
  vendorHash = "sha256-d9ZwK/LAZGgeagGsg3bGYnVykfQcCLUex0pe/PUCtkA=";
```
