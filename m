From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate usage of OpenGL utilties and NixOS options.
Date: Fri, 12 Apr 2024 18:06:29 +0000
Message-ID: <141803.c2052232859@nixpkgs.nixlore.dev>
In-Reply-To: <141803@nixpkgs.nixlore.dev>
References: <141803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141803#issuecomment-2052232859
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This thread is over my head, but I would like to check it [catboost](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/catboost/default.nix), [lightgbm](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/lightgbm/default.nix), and [python-modules/lightgbm](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/lightgbm/default.nix) need the same? All three have GPU or CUDA support options.

This is more about deprecating usage of the term `OpenGL`, as it's a bit of a misnomer. I don't see usage of the legacy OpenGL helpers in those packages.
