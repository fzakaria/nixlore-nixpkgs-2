From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build meson-built derivations (nix build permission denied errors)
Date: Sat, 06 Mar 2021 11:09:56 +0000
Message-ID: <115018.c791914120@nixpkgs.nixlore.dev>
In-Reply-To: <115018@nixpkgs.nixlore.dev>
References: <115018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115018#issuecomment-791914120
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! I'm not sure I fully understand your situation. What exactly do you mean by "un-updated"? Are you using `geoclue2` or `xdg-desktop-portal-wlr` through overlay?

Like you said, it sounds to me like a global meson or compiler problem, you probably need meson maintainers instead. Here is the meson sanity check, for reference: https://github.com/mesonbuild/meson/blob/ed252b87e02c39f7ab7ef81c681e3d933b600041/mesonbuild/compilers/c.py#L77-L79
