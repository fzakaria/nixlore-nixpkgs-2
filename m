From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Thu, 01 Jun 2023 21:58:26 +0000
Message-ID: <235454.rc1213723811@nixpkgs.nixlore.dev>
In-Reply-To: <235454.r1456359261@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.r1456359261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1213723811
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/default.nix b/pkgs/development/tools/analysis/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "3a7d18d6249cd1790cc63fb9018e0914462ec219";
> +    sha256 = "sha256-1nAKhUltQS1301JNrr0PQQrrf2W9Hj5gk1nbUhN4cXw=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    python310Full
> +    (boost.override { enablePython = true; python = python310Full; })

```suggestion
    (boost.override { enablePython = true; python = python310; })
```
