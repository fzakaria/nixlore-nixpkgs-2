From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.plexapi: 4.1.2 -> 4.3.1
Date: Mon, 08 Feb 2021 00:03:34 +0000
Message-ID: <112343.rc571722735@nixpkgs.nixlore.dev>
In-Reply-To: <112343.patch.5dfaf2de502a@nixpkgs.nixlore.dev>
References: <112343@nixpkgs.nixlore.dev> <112343.patch.5dfaf2de502a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112343#discussion_r571722735
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plexapi/default.nix b/pkgs/development/python-modules/plexapi/default.nix
> @@ -1,21 +1,35 @@
> [...]
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, requests
> +, tqdm
> +, websocket_client
> +, pytestCheckHook
> +, pillow

```suggestion
```

Since we don't run tests these two can be dropped.
