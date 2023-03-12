From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Sun, 12 Mar 2023 14:07:22 +0000
Message-ID: <215728.rc1133262156@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1132210522@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1132210522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1133262156
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    make doc-devkit-full
> +    '';
> +
> +  nativeCheckInputs = [
> +    python3Packages.robotframework
> +  ];
> +
> +  # There are test failures as of version 1.8.3

The tests were succeeding as of 1.8.2, but suddenly fail in 1.8.3. However, I have no idea why they fail (there are no error messages) and I'm not really familiar with robotframework.
I'm assuming that the failures are due to upstream bugs (since they were not present in 1.8.2), but I can't say for sure.
