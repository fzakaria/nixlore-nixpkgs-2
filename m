From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.adjusttext: init at 0.7.3
Date: Mon, 13 Sep 2021 00:19:57 +0000
Message-ID: <137462.rc706936297@nixpkgs.nixlore.dev>
In-Reply-To: <137462.rc706805049@nixpkgs.nixlore.dev>
References: <137462@nixpkgs.nixlore.dev> <137462.rc706805049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137462#discussion_r706936297
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adjustText/default.nix b/pkgs/development/python-modules/adjustText/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, numpy
> +, matplotlib
> +, fetchFromGitHub
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "adjustText";

Done in https://github.com/NixOS/nixpkgs/pull/137462/commits/975d350d51db0bcd956e5f57afd14ba53606144c.
