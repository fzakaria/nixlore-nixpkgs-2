From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add python packages: pyensembl and its dependencies, gffutils
Date: Fri, 20 Nov 2020 02:35:04 +0000
Message-ID: <89213.c730807042@nixpkgs.nixlore.dev>
In-Reply-To: <89213@nixpkgs.nixlore.dev>
References: <89213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89213#issuecomment-730807042
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general the preference is to have python packages available which enable an application, and less so to "just have the package". 



> However it is really cumbersome to build a derivation for each single python package, when you're working in a non-mainstream field.

You can use nix with venv to bring in missing python packages. I got a video about it https://www.youtube.com/watch?v=jXd-hkP4xnU , and some docs here: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-consume-python-modules-using-pip-in-a-virtual-environment-like-i-am-used-to-on-other-operating-systems

If you still want a pure nix way to do it, I would look at `mach-nix`https://github.com/DavHau/mach-nix
