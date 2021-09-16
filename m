From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Thu, 16 Sep 2021 21:27:35 +0000
Message-ID: <136924.rc710502236@nixpkgs.nixlore.dev>
In-Reply-To: <136924.rc706661422@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.rc706661422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r710502236
X-GitHub-Login: SuperSandro2000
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

Than we can't tag this as the version number. Can you just fetch that commit as a patch?
