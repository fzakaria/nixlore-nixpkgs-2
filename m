From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add jupyterlab as tool
Date: Sat, 26 Nov 2022 13:22:15 +0000
Message-ID: <170747.c1328045780@nixpkgs.nixlore.dev>
In-Reply-To: <170747@nixpkgs.nixlore.dev>
References: <170747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170747#issuecomment-1328045780
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO `python3Packages.jupyter` is much easier to use than the standalone `jupyter`. You just put it to a `python3.withPackages` and it works with other packages. With the standalone `jupyter` you need to override the `jupyter-kernel` to add packages to the environment. So I'm curious why you would want a standalone `jupyterlab`. This question also applies to #202996 as well.
