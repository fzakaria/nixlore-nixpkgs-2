From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.ismartgate: 4.0.4 -> 5.0.0
Date: Sun, 29 Jan 2023 09:26:58 +0000
Message-ID: <213074.rc1089910430@nixpkgs.nixlore.dev>
In-Reply-To: <213074.patch.3175a4d99fd6@nixpkgs.nixlore.dev>
References: <213074@nixpkgs.nixlore.dev> <213074.patch.3175a4d99fd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213074#discussion_r1089910430
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ismartgate/default.nix b/pkgs/development/python-modules/ismartgate/default.nix
> @@ -1,66 +1,58 @@
> [...]
>  , buildPythonPackage
> -, click
> -, defusedxml
> -, dicttoxml
>  , fetchFromGitHub
> -, httpx
> +, pythonOlder
> +  # build inputs

I'm not a fan of comments and grouping here because most approaches are not widely used or established among the maintainers. Everything which makes the sorting task a manual one should be avoided from my point of view. At least as long that the tool-based solution to do it is missing.
