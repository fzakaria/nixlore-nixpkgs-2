From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Monitor (0.12.0)
Date: Mon, 17 Jan 2022 09:51:13 +0000
Message-ID: <154578.c1014331777@nixpkgs.nixlore.dev>
In-Reply-To: <154578@nixpkgs.nixlore.dev>
References: <154578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154578#issuecomment-1014331777
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>downstream workaround should be something like `NIX_LDFLAGS = "-lXext";`, actually this seems to work, builds and launches.

i don't understand what it does, but it works

>Also I noticed that we maybe need `"-Dindicator-wingpanel=enabled"` in `mesonFlags`, haven't tested yet.

I noticed before that the indicators do not work. I'll try it.
