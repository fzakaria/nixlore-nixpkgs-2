From: "gdinh" <gdinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openturns: init at 1.19
Date: Wed, 07 Sep 2022 18:35:07 +0000
Message-ID: <188345.rc965158791@nixpkgs.nixlore.dev>
In-Reply-To: <188345.rc962359305@nixpkgs.nixlore.dev>
References: <188345@nixpkgs.nixlore.dev> <188345.rc962359305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188345#discussion_r965158791
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openturns/default.nix b/pkgs/development/libraries/openturns/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    pagmo2
> +    ipopt
> +  ] ++ lib.optionals enablePython [
> +    python3Packages.python
> +    python3Packages.matplotlib
> +    python3Packages.psutil
> +    python3Packages.dill
> +  ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Accelerate;

✅
