From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Tue, 07 Feb 2023 01:01:23 +0000
Message-ID: <213832.rc1098070286@nixpkgs.nixlore.dev>
In-Reply-To: <213832.rc1096671763@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.rc1096671763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1098070286
X-GitHub-Login: NickCao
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

Then just use `substituteInPlace`, patches are harder to update later.
