From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycfdns: init at 1.2.1
Date: Sat, 23 Jan 2021 22:22:37 +0000
Message-ID: <110592.rc563206634@nixpkgs.nixlore.dev>
In-Reply-To: <110592.rc563165220@nixpkgs.nixlore.dev>
References: <110592@nixpkgs.nixlore.dev> <110592.rc563165220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110592#discussion_r563206634
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycfdns/default.nix b/pkgs/development/python-modules/pycfdns/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pycfdns";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {

I prefer to use the upstream location of the source when ever possible.
