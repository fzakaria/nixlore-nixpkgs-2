From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sun, 16 Aug 2020 17:15:12 +0000
Message-ID: <94537.rc471136329@nixpkgs.nixlore.dev>
In-Reply-To: <94537.rc471035536@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.rc471035536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r471136329
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspread/default.nix b/pkgs/development/python-modules/pyspread/default.nix
> @@ -1,56 +1,67 @@
> [...]
> -, xlrd
> -, xlwt
> -, jedi
> -, pyenchant
> -, basemap
> -, pygtk
> +{ lib
> +, pythonFull

I have rename the application part to `pyspread-app`, and move it into `all-packages.nix`.
The python-module part is renamed to `pyspread`.

Python interpreter used by `python-app` is now from `pkgs.python3`.
