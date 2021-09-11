From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Sat, 11 Sep 2021 19:42:25 +0000
Message-ID: <136924.rc706661676@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.133c3767b460@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.133c3767b460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r706661676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "python3-gnutls";
> +  version = "3.1.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "AGProjects";
> +    repo = "python3-gnutls";
> +    rev = "324b78f7cd3d9fe58c89c7f0b2bf94199bd6a6e5";

https://github.com/AGProjects/python3-gnutls/issues/2
