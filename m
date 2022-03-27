From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3-credentials: init at 0.10
Date: Sun, 27 Mar 2022 21:39:08 +0000
Message-ID: <165909.rc835966009@nixpkgs.nixlore.dev>
In-Reply-To: <165909.rc835907880@nixpkgs.nixlore.dev>
References: <165909@nixpkgs.nixlore.dev> <165909.rc835907880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165909#discussion_r835966009
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3-credentials/default.nix b/pkgs/development/python-modules/s3-credentials/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    click-default-group
> +    boto3
> +  ];
> +
> +  # tests aren't included in the PyPI packages

sounds good. the tests are now included and run :)
