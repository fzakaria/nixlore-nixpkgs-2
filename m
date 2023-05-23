From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 23 May 2023 03:56:06 +0000
Message-ID: <227333.rc1201485355@nixpkgs.nixlore.dev>
In-Reply-To: <227333.rc1195067211@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.rc1195067211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1201485355
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-test-utils/default.nix b/pkgs/development/python-modules/opentelemetry-test-utils/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    opentelemetry-api
> +    opentelemetry-sdk
> +  ];
> +
> +  propagatedBuildInputs = [ asgiref ];

They are. With the `passthru.tests` I can fix this.
