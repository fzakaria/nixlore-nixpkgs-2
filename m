From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pyqt5_sip: init at 12.9.1
Date: Tue, 15 Feb 2022 10:42:45 +0000
Message-ID: <160125.rc806693181@nixpkgs.nixlore.dev>
In-Reply-To: <160125.patch.19f52c381874@nixpkgs.nixlore.dev>
References: <160125@nixpkgs.nixlore.dev> <160125.patch.19f52c381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160125#discussion_r806693181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/sip.nix b/pkgs/development/python-modules/pyqt/sip.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "PyQt5_sip";

```suggestion
  pname = "pyqt5-sip";
```
normalised it should look like this.
