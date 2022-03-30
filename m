From: "tinywrkb" <tinywrkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto-fonts-cjk variable font doesn't work in gedit
Date: Wed, 30 Mar 2022 23:46:27 +0000
Message-ID: <156131.c1083788915@nixpkgs.nixlore.dev>
In-Reply-To: <156131@nixpkgs.nixlore.dev>
References: <156131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156131#issuecomment-1083788915
X-GitHub-Login: tinywrkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a NixOS user, but I also hit this issue. This seems to be related to HarfBuzz, and it looks like it's fixed in ~~4.0.0~~ 3.3.0, commit da7dba0002616eab73b7dd1621274992ce6eb2aa.  
Be aware that even if fixed for the system, it will be still broken for everything else that brings its own broken libharfbuzz.  
I create an MR for Flatpak, so hopefully it will be soon fixed there, but good luck with AppImages, I expect that they will be broken for a while.
