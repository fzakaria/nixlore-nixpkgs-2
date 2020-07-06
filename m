From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP pythonPackages.pypdftk: init at 0.4
Date: Mon, 06 Jul 2020 20:00:48 +0000
Message-ID: <89941.rc450449547@nixpkgs.nixlore.dev>
In-Reply-To: <89941.patch.995722621a3a@nixpkgs.nixlore.dev>
References: <89941@nixpkgs.nixlore.dev> <89941.patch.995722621a3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89941#discussion_r450449547
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdftk/default.nix b/pkgs/development/python-modules/pypdftk/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv
> +, buildPythonPackage
> +, fetchPypi
> +#, glibcLocales

Please remove that comment.
