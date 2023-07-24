From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 24 Jul 2023 15:51:58 +0000
Message-ID: <244656.rc1272452703@nixpkgs.nixlore.dev>
In-Reply-To: <244656.r1543788205@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.r1543788205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1272452703
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
> @@ -1,6 +1,6 @@
>  { lib
>  , buildPythonPackage
> -, fetchFromGitHub
> +, fetchPypi

Please revert that. 3.2.0 is tagged on GitHub.
