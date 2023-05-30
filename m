From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 30 May 2023 13:48:28 +0000
Message-ID: <227333.rc1210304090@nixpkgs.nixlore.dev>
In-Reply-To: <227333.rc1210161074@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.rc1210161074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1210304090
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-api/default.nix b/pkgs/development/python-modules/opentelemetry-api/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, buildPythonPackage
> +, pythonPackages

`pythonPackages` is overridden to be `self`: https://github.com/NixOS/nixpkgs/blob/d960ef5911882d64d3a57358a438597b061f9f42/pkgs/development/interpreters/python/python-packages-base.nix#L102

However, I'll be removing this reference to adopt your other suggestion.
