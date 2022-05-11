From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Wed, 11 May 2022 15:05:36 +0000
Message-ID: <110336.rc870433789@nixpkgs.nixlore.dev>
In-Reply-To: <110336@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r870433789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/remctl/no-setup-requires-pytestrunner.patch b/pkgs/development/python-modules/remctl/no-setup-requires-pytestrunner.patch
> @@ -0,0 +1,11 @@
> +--- a/setup.py  2022-05-10 12:59:25.122838422 -0400
> ++++ b/setup.py  2022-05-10 12:59:44.336239263 -0400
> +@@ -112,7 +112,7 @@
> +     "long_description": "\n".join(doclines[2:]),
> +     "license": "MIT",
> +     "install_requires": ['typing;python_version<"3.5"'],
> +-    "setup_requires": ["pytest-runner"],

Please use subsituteInPlace postPatch instead so that we do not need to update the patch.
