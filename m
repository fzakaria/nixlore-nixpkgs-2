From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Sun, 14 Jun 2020 05:28:29 +0000
Message-ID: <90267.c643720856@nixpkgs.nixlore.dev>
In-Reply-To: <90267@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#issuecomment-643720856
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [documentation](https://rmlint.readthedocs.io/en/latest/gui.html):

    If you compiled rmlint from source, scons will try to build and install the GUI, except you pass --without-gui to it.

Therefore, a `withGui` derivation flag would definitely make sense, wouldn't it ?
