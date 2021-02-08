From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: init at 3.4.0
Date: Mon, 08 Feb 2021 16:47:12 +0000
Message-ID: <111396.c775282255@nixpkgs.nixlore.dev>
In-Reply-To: <111396@nixpkgs.nixlore.dev>
References: <111396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111396#issuecomment-775282255
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. That was my bad. I hadn't realized ovito was already packaged. Sorry about that. My best guess is I searched for `ovita` when I checked [search.nixos.org](https://search.nixos.org/packages) instead of `ovito` (originally had the name wrong in my head).

I'm thinking maybe though, since it really is a GUI applications first and a python library second, maybe a second pull that

* combine the two derivations into the `pkgs/applications/graphical/ovito` location
* use the standard `toPythonModule` thing on this to give the python bindings
