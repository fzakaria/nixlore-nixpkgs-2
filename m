From: "dnicolodi" <dnicolodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: build fails with python 3.12
Date: Fri, 29 Sep 2023 14:14:50 +0000
Message-ID: <253751.c1740964775@nixpkgs.nixlore.dev>
In-Reply-To: <253751@nixpkgs.nixlore.dev>
References: <253751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253751#issuecomment-1740964775
X-GitHub-Login: dnicolodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The released meson version depends on `distutils` which has been removed from Python 3.12. The next meson version will remove the dependency on `distutils`. `setuptools` embeds a copy of `distutils`, thus, until the next meson version is released, you may want to install `setuptools` on Python 3.12 to get the `distutils` module.
