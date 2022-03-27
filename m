From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3-credentials: init at 0.10
Date: Sun, 27 Mar 2022 13:29:47 +0000
Message-ID: <165909.rc835907880@nixpkgs.nixlore.dev>
In-Reply-To: <165909.patch.c5914daa9f80@nixpkgs.nixlore.dev>
References: <165909@nixpkgs.nixlore.dev> <165909.patch.c5914daa9f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165909#discussion_r835907880
X-GitHub-Login: fabaff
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

Upstream is [tagging](https://github.com/simonw/s3-credentials/releases) the source. Could you check if the tests could be executed by using `fetchFromGitHub` to get the release tarball?
