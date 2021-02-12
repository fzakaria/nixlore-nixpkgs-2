From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lice: 0.4 -> 0.6
Date: Fri, 12 Feb 2021 14:09:14 +0000
Message-ID: <112895.rc575250472@nixpkgs.nixlore.dev>
In-Reply-To: <112895.rc575227328@nixpkgs.nixlore.dev>
References: <112895@nixpkgs.nixlore.dev> <112895.rc575227328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112895#discussion_r575250472
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
> @@ -1,21 +1,28 @@
> [...]
> +    setuptools
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = "pytest";

fixed it. Thanks!
