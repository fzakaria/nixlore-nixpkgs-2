From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkov: 1.0.674 -> 2.0.496
Date: Thu, 21 Oct 2021 09:17:41 +0000
Message-ID: <142264.rc733483113@nixpkgs.nixlore.dev>
In-Reply-To: <142264.patch.de3f35e9adb3@nixpkgs.nixlore.dev>
References: <142264@nixpkgs.nixlore.dev> <142264.patch.de3f35e9adb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142264#discussion_r733483113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedx-python-lib/default.nix b/pkgs/development/python-modules/cyclonedx-python-lib/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    requirements-parser
> +    setuptools
> +    toml
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    tox

Is that really required?
