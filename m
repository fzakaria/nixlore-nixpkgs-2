From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-python-api: init at 0.0.3
Date: Sun, 27 Aug 2023 04:45:43 +0000
Message-ID: <244551.rc1306598838@nixpkgs.nixlore.dev>
In-Reply-To: <244551.rc1290289751@nixpkgs.nixlore.dev>
References: <244551@nixpkgs.nixlore.dev> <244551.rc1290289751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244551#discussion_r1306598838
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  nativeBuildInputs = [ setuptools ];
> +
> +  pythonImportsCheck = [ "zephyr" ];
> +
> +  meta = {
> +    homepage = "https://github.com/nassauwinter/zephyr-python-api";
> +    description = "This is a set of wrappers for Zephyr Scale (TM4J) REST API.";

> The period still remains.

Just fixed this. Thanks for looking into this!
