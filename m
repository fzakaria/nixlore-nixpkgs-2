From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flet: init at 0.6.2
Date: Fri, 28 Jul 2023 15:19:04 +0000
Message-ID: <229482.rc1277690613@nixpkgs.nixlore.dev>
In-Reply-To: <229482.patch.47ffbb993d94@nixpkgs.nixlore.dev>
References: <229482@nixpkgs.nixlore.dev> <229482.patch.47ffbb993d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229482#discussion_r1277690613
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flet/pyproject.toml.patch b/pkgs/development/python-modules/flet/pyproject.toml.patch
> @@ -0,0 +1,11 @@
> +--- a/pyproject.toml
> ++++ b/pyproject.toml
> +@@ -20,7 +20,7 @@ flet-core = "0.6.2"
> + python = "^3.7"
> + typing-extensions = { version = "^4.4.0", python = "<3.8" }
> + websocket-client = "^1.4.2"
> +-watchdog = "^2.2.1"
> ++watchdog = ">=2.2.1"

Use `pythonRelaxDepsHook` instead.
