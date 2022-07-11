From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.selenium: FileNotFoundError: [Errno 2] No such file or directory, 'getAttribute.js'
Date: Mon, 11 Jul 2022 09:46:41 +0000
Message-ID: <181035.c1180187604@nixpkgs.nixlore.dev>
In-Reply-To: <181035@nixpkgs.nixlore.dev>
References: <181035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181035#issuecomment-1180187604
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to [SeleniumHQ/selenium#10083 (comment)](https://github.com/SeleniumHQ/selenium/issues/10083#issuecomment-982068916), the recommended way to build from source is invoking `bazel build //py:selenium-wheel` on the source repository. I am not familiar with bazel and the python packaging framework in Nixpkgs but would it be possible to utilize bazel in the selenium build process?

bazel is always a huge pain point and makes everything in nix a bit harder than necessary. So I would really try to avoid using it. We probably end up doing the build steps manually.
