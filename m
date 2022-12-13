From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.poetry is broken on unstable
Date: Tue, 13 Dec 2022 12:08:06 +0000
Message-ID: <204494.c1348391627@nixpkgs.nixlore.dev>
In-Reply-To: <204494@nixpkgs.nixlore.dev>
References: <204494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204494#issuecomment-1348391627
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks just came across this issue myself but I'd like to add something: Is it expected that `pkgs.poetry` and `pkgs.python3Packages.poetry` are different packages?

The former is 1.3.0 and appears to be defined here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/poetry2nix/poetry2nix/pkgs/poetry/default.nix#L50 and builds fine.

The latter is 1.2.2 and defined here: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/poetry/default.nix#L147 and suffers from the issue described here.
