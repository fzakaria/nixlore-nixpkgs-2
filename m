From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gtk*: look for config files in /etc/
Date: Mon, 16 Jan 2023 03:20:09 +0000
Message-ID: <210824.c1383420846@nixpkgs.nixlore.dev>
In-Reply-To: <210824@nixpkgs.nixlore.dev>
References: <210824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210824#issuecomment-1383420846
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To manage system-wide gtk configuration declaratively by `environment.etc`. Potentialy it would be nice to write a module for this in the Future

If this helps declarative config then great I'd love that, but I don't know GTK internals very well and I'm not entirely clear on what this lets you configure that you couldn't before?

(I already manage a few things like GTK theme settings in `/etc/gtk-3.0/settings.ini`, for example)
