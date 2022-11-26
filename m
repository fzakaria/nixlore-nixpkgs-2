From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.svg2tikz: 1.0.0 -> unstable-2021-01-12
Date: Sat, 26 Nov 2022 18:04:05 +0000
Message-ID: <202969.c1328089819@nixpkgs.nixlore.dev>
In-Reply-To: <202969@nixpkgs.nixlore.dev>
References: <202969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202969#issuecomment-1328089819
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ ./results/svg2tikz/bin/svg2tikz 
> The fantastic lxml wrapper for libxml2 is required by inkex.py and therefore this extension. Please download and install the latest version from http://cheeseshop.python.org/pypi/lxml/, or install it through your package manager by a command like: sudo apt-get install python-lxml
> ```

This must be some problem with having multiple Python versions in your environment, `lxml` is already in `propagatedBuildInputs` and it works for me.
