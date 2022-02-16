From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nyxt-2.2.3: ERROR **: 00:27:46.959: Unable to configure xdg-desktop-portal access in the WebKit sandbox: GApplication is required.
Date: Wed, 16 Feb 2022 10:50:37 +0000
Message-ID: <158005.c1041357992@nixpkgs.nixlore.dev>
In-Reply-To: <158005@nixpkgs.nixlore.dev>
References: <158005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158005#issuecomment-1041357992
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be tracked down to webkitgtk updates:
https://github.com/atlas-engineer/nyxt/issues/1781
https://github.com/atlas-engineer/nyxt/pull/1505#issuecomment-961925290
