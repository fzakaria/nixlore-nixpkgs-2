From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ueforth: init
Date: Sun, 28 Nov 2021 20:18:52 +0000
Message-ID: <146235.rc757945769@nixpkgs.nixlore.dev>
In-Reply-To: <146235.rc757745536@nixpkgs.nixlore.dev>
References: <146235@nixpkgs.nixlore.dev> <146235.rc757745536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146235#discussion_r757945769
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ueforth/default.nix b/pkgs/development/interpreters/ueforth/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, stdenv, fetchFromGitHub
> +, nodejs, python
> +}:

I like to separate library functions to facilitate the build from actual build inputs in this way, but ok, I guess for few parameters like this, it can fit on a single line ...
