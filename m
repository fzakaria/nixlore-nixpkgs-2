From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygls: 0.9.0 -> 0.9.1
Date: Thu, 01 Oct 2020 04:45:28 +0000
Message-ID: <99216.rc497980852@nixpkgs.nixlore.dev>
In-Reply-To: <99216.rc497975488@nixpkgs.nixlore.dev>
References: <99216@nixpkgs.nixlore.dev> <99216.rc497975488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99216#discussion_r497980852
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -1,30 +1,29 @@
> -{ stdenv, buildPythonPackage, isPy3k, fetchFromGitHub
> -, mock, pytest, pytest-asyncio
> +{ stdenv

It wasn't just an artifact, I was explicitly asked to use `stdenv.lib` instead of just `lib`
