From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Sun, 05 Feb 2023 21:06:49 +0000
Message-ID: <213832.rc1096807359@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1096671763@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1096671763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1096807359
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/riscof/gitpython-version.patch b/pkgs/development/python-modules/riscof/gitpython-version.patch
> @@ -0,0 +1,10 @@
> [...]
> +--- a/riscof/requirements.txt
> ++++ b/riscof/requirements.txt
> +@@ -1,4 +1,4 @@
> +-GitPython==3.1.17
> ++GitPython
> + click>=7.1.2
> + Jinja2>=2.10.1
> + pytz>=2019.1

Am I missing something or does it not work with test dependencies?
