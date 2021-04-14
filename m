From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.surt: init at 0.3.1
Date: Wed, 14 Apr 2021 17:47:04 +0000
Message-ID: <119441.rc613453036@nixpkgs.nixlore.dev>
In-Reply-To: <119441.rc613443412@nixpkgs.nixlore.dev>
References: <119441@nixpkgs.nixlore.dev> <119441.rc613443412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119441#discussion_r613453036
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov
> +  ];
> +
> +  checkPhase = ''

Ahhh, that makes sense. Yeah, I don't think generating the coverage makes much sense as part of a package build, and the verbose output isn't necessarily useful all the time either. I was mostly curious where it had come from :)
