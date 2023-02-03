From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aio-pika: init at 8.3.0
Date: Fri, 03 Feb 2023 12:08:35 +0000
Message-ID: <214187.rc1095731285@nixpkgs.nixlore.dev>
In-Reply-To: <214187.rc1095361360@nixpkgs.nixlore.dev>
References: <214187@nixpkgs.nixlore.dev> <214187.rc1095361360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214187#discussion_r1095731285
X-GitHub-Login: emilytrau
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

ty
