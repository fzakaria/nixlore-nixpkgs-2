From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 05:46:02 +0000
Message-ID: <152069.rc795356820@nixpkgs.nixlore.dev>
In-Reply-To: <152069.rc795344828@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.rc795344828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795356820
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seafobj/setuptools.patch b/pkgs/development/python-modules/seafobj/setuptools.patch
> @@ -0,0 +1,24 @@
> [...]
> +new file mode 100644
> +index 0000000..898cbe7
> +--- /dev/null
> ++++ b/setup.py
> +@@ -0,0 +1,18 @@
> ++from setuptools import setup, find_packages
> ++
> ++__version__ = '7.0.0'

I guess I packaged the pre-release of the next version, but then I'd have to predict what the next version number for seafobj would be.
