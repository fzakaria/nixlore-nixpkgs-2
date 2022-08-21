From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 21 Aug 2022 01:27:23 +0000
Message-ID: <187032.rc950768605@nixpkgs.nixlore.dev>
In-Reply-To: <187032.patch.9a044cc6ce0f@nixpkgs.nixlore.dev>
References: <187032@nixpkgs.nixlore.dev> <187032.patch.9a044cc6ce0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187032#discussion_r950768605
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpy/default.nix b/pkgs/development/python-modules/ffmpy/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ffmpy";
> +  version = "0.3.0";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  # The github repo has no release tags, the pypi distribution has no tests.
> +  # This package is quite trivial anyway, and the tests mainly play around with the ffmpeg cli interface.

```suggestion
  # This package is quite trivial anyway, and the tests mainly play around with the ffmpeg cli interface.
  # https://github.com/Ch00k/ffmpy/issues/60
```
