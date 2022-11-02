From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpython dev headers
Date: Wed, 02 Nov 2022 16:52:41 +0000
Message-ID: <199037.c1300895739@nixpkgs.nixlore.dev>
In-Reply-To: <199037@nixpkgs.nixlore.dev>
References: <199037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199037#issuecomment-1300895739
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like your goal is to set up a development environment for [cython](https://github.com/cython/cython)? If so, I do think it needs to be constructed by reverse engineering how its `setup.py` works. Since `nix` does not install into a [FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard) directory, builds often need to be told where to find files. Can you share what you have currently?
