From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamos-devkit: init at 0.20221101
Date: Sat, 19 Nov 2022 02:55:23 +0000
Message-ID: <201671.rc1027022388@nixpkgs.nixlore.dev>
In-Reply-To: <201671.patch.7a6755b91ac3@nixpkgs.nixlore.dev>
References: <201671@nixpkgs.nixlore.dev> <201671.patch.7a6755b91ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201671#discussion_r1027022388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weakrefmethod/default.nix b/pkgs/development/python-modules/weakrefmethod/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-N7wfu1V1rPghctTre2/EQS131aHXDf8sH4pFdDAc2mY=";
> +  };
> +
> +  doCheck = false;

Why are checks disabled?
