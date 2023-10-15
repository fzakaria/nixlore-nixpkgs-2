From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsilence: init at 1.0.9
Date: Sun, 15 Oct 2023 04:23:22 +0000
Message-ID: <258179.rc1359757796@nixpkgs.nixlore.dev>
In-Reply-To: <258179@nixpkgs.nixlore.dev>
References: <258179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258179#discussion_r1359757796
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsilence/default.nix b/pkgs/development/python-modules/unsilence/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pythonRelaxDepsHook,
> +  rich,
> +  ffmpeg,
> +  setuptools,
> +  ...

... is unnecessary
