From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hatch-vcs: init at 0.2.0
Date: Mon, 09 May 2022 15:09:37 +0000
Message-ID: <172205.c1121228123@nixpkgs.nixlore.dev>
In-Reply-To: <172205@nixpkgs.nixlore.dev>
References: <172205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172205#issuecomment-1121228123
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this doesn't "just work":

```
Processing ./hatch_vcs-0.2.0-py2.py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement setuptools-scm>=6.4.0; python_version > "3" (from hatch-vcs) (from versions: none)
ERROR: No matching distribution found for setuptools-scm>=6.4.0; python_version > "3"

```
