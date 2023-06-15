From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Thu, 15 Jun 2023 10:14:44 +0000
Message-ID: <235454.rc1230781518@nixpkgs.nixlore.dev>
In-Reply-To: <235454.rc1230773460@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.rc1230773460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1230781518
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/banana-vera/default.nix b/pkgs/development/tools/analysis/banana-vera/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "banana-vera";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-1nAKhUltQS1301JNrr0PQQrrf2W9Hj5gk1nbUhN4cXw=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    python310

I assume it's because upstream explicitly specified Python 3.10 [in the release](https://github.com/Epitech/banana-vera/releases/tag/v1.3.0-python3.10) and [in commit name](https://github.com/Epitech/banana-vera/commit/3a7d18d6249cd1790cc63fb9018e0914462ec219)
