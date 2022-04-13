From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Wed, 13 Apr 2022 10:35:39 +0000
Message-ID: <158005.c1097894615@nixpkgs.nixlore.dev>
In-Reply-To: <158005@nixpkgs.nixlore.dev>
References: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005#issuecomment-1097894615
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a nixpkgs issue. If I build nyxt from scratch, i.e. `make all` in the nix shell using `build-scripts/shell.nix` in the nyxt project, `export WEBKIT_FORCE_SANDBOX=0` is not needed. I also test running the locally built nyxt with `export WEBKIT_FORCE_SANDBOX=1`, it also works well.


I am new to common lisp. Do you have any ideas? @nlewo @7c6f434c @sternenseemann
