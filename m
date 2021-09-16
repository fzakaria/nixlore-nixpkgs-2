From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Thu, 16 Sep 2021 18:47:07 +0000
Message-ID: <138028.rc710384739@nixpkgs.nixlore.dev>
In-Reply-To: <138028.rc709541028@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev> <138028.rc709541028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#discussion_r710384739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kerbrute/default.nix b/pkgs/tools/security/kerbrute/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ok/yttRSkCaEdV4aM2670qERjgDBll6Oi3L5TV5YEEA=";
> +  };
> +
> +  # This package does not have any tests
> +  doCheck = false;

We should definitely add it if it works.
