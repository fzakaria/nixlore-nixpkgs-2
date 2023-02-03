From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aio-pika: init at 8.3.0
Date: Fri, 03 Feb 2023 05:11:28 +0000
Message-ID: <214187.rc1095361360@nixpkgs.nixlore.dev>
In-Reply-To: <214187.patch.dfecf2c2655b@nixpkgs.nixlore.dev>
References: <214187@nixpkgs.nixlore.dev> <214187.patch.dfecf2c2655b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214187#discussion_r1095361360
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    aiormq
> +    yarl
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook

`pytestCheckHook` should be in `nativeCheckInputs`
