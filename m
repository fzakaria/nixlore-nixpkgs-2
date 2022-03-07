From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cobang: init at 0.9.6
Date: Mon, 07 Mar 2022 15:46:22 +0000
Message-ID: <149729.rc820836134@nixpkgs.nixlore.dev>
In-Reply-To: <149729.rc820605501@nixpkgs.nixlore.dev>
References: <149729@nixpkgs.nixlore.dev> <149729.rc820605501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149729#discussion_r820836134
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiss-headers/default.nix b/pkgs/development/python-modules/kiss-headers/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-/eTRyxFyAKQMzE/JjdoEN3w0lRiaIJcsJHTWV8M0CYQ=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-cov

Sorry, didn't get what to do here. If I remove pytest-cov, the checks will throw the following error:

```
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=kiss_headers --cov-report=term-missing
  inifile: /build/source/setup.cfg
  rootdir: /build/source
```
