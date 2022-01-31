From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 05:46:42 +0000
Message-ID: <152069.rc795357347@nixpkgs.nixlore.dev>
In-Reply-To: <152069.rc795344828@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.rc795344828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795357347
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

Filed an issue upstream for adding setuptools support: https://github.com/haiwen/seafobj/issues/57
