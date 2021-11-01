From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Mon, 01 Nov 2021 08:02:38 +0000
Message-ID: <143679.rc740020350@nixpkgs.nixlore.dev>
In-Reply-To: <143679.rc739880568@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.rc739880568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r740020350
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +python3Packages,
> +pythonOlder }:
> +
> +buildPythonPackage rec {
> +  pname = "stanza";
> +  version = "1.3.0";
> +
> +  src = python3Packages.fetchPypi {

Changed to `fetchFromGitHub` without `python3Packages`.
