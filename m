From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python310Packages.dm-haiku: 0.0.6 -> 0.0.7
Date: Fri, 24 May 2024 18:58:12 +0000
Message-ID: <181326.rc1613896046@nixpkgs.nixlore.dev>
In-Reply-To: <181326.patch.94278a00696c@nixpkgs.nixlore.dev>
References: <181326@nixpkgs.nixlore.dev> <181326.patch.94278a00696c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181326#discussion_r1613896046
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-env/default.nix b/pkgs/development/python-modules/dm-env/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "dm_env"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Pure Python client for Apache Kafka";
> +    homepage = "https://github.com/dpkp/kafka-python";

It seems that the description and homepage here should be updated to be `dm-env`'s.
