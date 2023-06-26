From: "jamesdbrock" <jamesdbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages pyside6 egg-info
Date: Mon, 26 Jun 2023 13:21:20 +0000
Message-ID: <239905.c1607464878@nixpkgs.nixlore.dev>
In-Reply-To: <239905@nixpkgs.nixlore.dev>
References: <239905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239905#issuecomment-1607464878
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, it’s just that `pip list` doesn’t list `pyside6` (or `shiboken6`). But they are “installed,” in some sense, because the `python` in the environment can import modules from them.

I guess `pip list` is not a reliable query for which packages are “installed” in the environment.
