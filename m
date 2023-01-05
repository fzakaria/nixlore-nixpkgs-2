From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Thu, 05 Jan 2023 23:55:33 +0000
Message-ID: <208939.rc1062991463@nixpkgs.nixlore.dev>
In-Reply-To: <208939.rc1062926695@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.rc1062926695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1062991463
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  checkInputs = [
> +    xgboost
> +  ];
> +
> +  dontWrapQtApps = true;
> +
> +  disabledTests = [
> +    ""

Also I don't think `disabledTests` does anything without `pytestCheckHook`
