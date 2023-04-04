From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepl: init at 1.13.0
Date: Tue, 04 Apr 2023 15:16:11 +0000
Message-ID: <216937.rc1157411911@nixpkgs.nixlore.dev>
In-Reply-To: <216937.patch.01fbc66669f8@nixpkgs.nixlore.dev>
References: <216937@nixpkgs.nixlore.dev> <216937.patch.01fbc66669f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216937#discussion_r1157411911
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepl/default.nix b/pkgs/development/python-modules/deepl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, pythonOlder
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deepl";
> +  version = "1.13.0";
> +

Missing `format` attribute
