From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: cleanup install layout, fix sysconfig paths
Date: Sun, 02 Jul 2023 02:53:56 +0000
Message-ID: <240301.c1616318386@nixpkgs.nixlore.dev>
In-Reply-To: <240301@nixpkgs.nixlore.dev>
References: <240301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240301#issuecomment-1616318386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a patch which fixes the include directory under $out/include and in turn also a fix for pybind11 which is very tightly coupled to this.

@ofborg build pypy3 pypy3.pkgs.pybind11
