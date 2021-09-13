From: "charlieshanley" <charlieshanley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Mon, 13 Sep 2021 14:30:14 +0000
Message-ID: <136924.rc707391923@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661422@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r707391923
X-GitHub-Login: charlieshanley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "python3-application";
> +  version = "3.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-application";
> +    rev = "8209f3334c9b603fc81509333c38909755f663db";

In this case I want a commit (specifically [this one](https://github.com/AGProjects/python3-application/commit/695f7d769e69c84e065872ffb403157d0af282fd)) that was made after the most recent tag, which is `3.0.3` .
