From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.pysmartapp, python3Packages.pysmartthings, python3Packages.smhi, python3Packages.homeconnect
Date: Thu, 15 Apr 2021 19:05:44 +0000
Message-ID: <119555.rc614323397@nixpkgs.nixlore.dev>
In-Reply-To: <119555.r637036445@nixpkgs.nixlore.dev>
References: <119555@nixpkgs.nixlore.dev> <119555.r637036445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119555#discussion_r614323397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmartthings/default.nix b/pkgs/development/python-modules/pysmartthings/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "0v7f70fd9p5cx031qcy6hz76nkpg2vkvpf5ihzvqwvsghwimxw7i";
> +  };
> +
> +  propagatedBuildInputs = [
> +    aiohttp
> +  ];
> +
> +  doCheck = false;

Why did you disable tests?
