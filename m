From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PyQt6: init at 6.4.0
Date: Sat, 20 Aug 2022 22:29:27 +0000
Message-ID: <186689.rc950749715@nixpkgs.nixlore.dev>
In-Reply-To: <186689.patch.1824a128a150@nixpkgs.nixlore.dev>
References: <186689@nixpkgs.nixlore.dev> <186689.patch.1824a128a150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186689#discussion_r950749715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/6.x.nix b/pkgs/development/python-modules/pyqt/6.x.nix
> @@ -0,0 +1,138 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyQt6";
> +  version = "6.3.1";
> +  format = "pyproject";
> +
> +  disabled = isPy27;

We probably also don't support python 3.3/3.4 so pythonOlder should be used.
