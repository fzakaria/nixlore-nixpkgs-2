From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-machete: fix tests
Date: Wed, 22 Sep 2021 16:21:30 +0000
Message-ID: <138958.rc714109216@nixpkgs.nixlore.dev>
In-Reply-To: <138958.rc714104597@nixpkgs.nixlore.dev>
References: <138958@nixpkgs.nixlore.dev> <138958.rc714104597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138958#discussion_r714109216
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -1,6 +1,6 @@
>  { lib, buildPythonApplication, fetchPypi
>  , installShellFiles, pbr
> -, flake8, mock, pycodestyle, pylint, tox
> +, flake8, mock, pycodestyle, pylint, tox, stestr

Done
