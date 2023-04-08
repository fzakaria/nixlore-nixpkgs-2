From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.mongodb`
Date: Sat, 08 Apr 2023 08:21:06 +0000
Message-ID: <225209.c1500823792@nixpkgs.nixlore.dev>
In-Reply-To: <225209@nixpkgs.nixlore.dev>
References: <225209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225209#issuecomment-1500823792
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is [sconsPackages.scons_3_1_2](https://search.nixos.org/packages?channel=22.11&from=0&size=50&sort=relevance&type=packages&query=scons) that plain does not work, but even if I hack around it by adding necessary `PYTHONPATH`s, the build still fails with failures to find `pkg_resources` or whatever other python packages when processing mongo’s build files.
