From: "hansfbaier" <hansfbaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.fasm: init at 0.0.2.post100
Date: Mon, 09 Oct 2023 07:44:30 +0000
Message-ID: <251333.rc1349955877@nixpkgs.nixlore.dev>
In-Reply-To: <251333.rc1339576095@nixpkgs.nixlore.dev>
References: <251333@nixpkgs.nixlore.dev> <251333.rc1339576095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251333#discussion_r1349955877
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fasm/default.nix b/pkgs/development/python-modules/fasm/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "fasm";
> +  version = "0.0.2.post100";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {

OK thanks!
