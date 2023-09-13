From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3scanner: init at 2.0.2
Date: Wed, 13 Sep 2023 22:00:14 +0000
Message-ID: <225164.rc1325119684@nixpkgs.nixlore.dev>
In-Reply-To: <225164.patch.c80e00b04abd@nixpkgs.nixlore.dev>
References: <225164@nixpkgs.nixlore.dev> <225164.patch.c80e00b04abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225164#discussion_r1325119684
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/s3scanner/default.nix b/pkgs/tools/security/s3scanner/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-RRx2u+PHxcdinemQoekExH2+TU+brGJud7XmeZ3ARc4=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    boto3
> +  ];

please add pythonDisableOlder and importCheck
