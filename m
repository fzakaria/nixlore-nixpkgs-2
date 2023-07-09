From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.experiment-utilities: init at 0.3.3
Date: Sun, 09 Jul 2023 20:22:37 +0000
Message-ID: <242506.rc1257536848@nixpkgs.nixlore.dev>
In-Reply-To: <242506.patch.4ccdd2d01731@nixpkgs.nixlore.dev>
References: <242506@nixpkgs.nixlore.dev> <242506.patch.4ccdd2d01731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242506#discussion_r1257536848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/experiment-utilities/default.nix b/pkgs/development/python-modules/experiment-utilities/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  disabledTests = [
> +    "test_experimentstarter"
> +  ];
> +
> +  pythonImportsCheck = [ "exputils" ];
> +
> +  meta = with lib; {
> +    homepage = "";

we should set this, if none is available we can use the github page
