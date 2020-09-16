From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 05:24:05 +0000
Message-ID: <98030.c693178145@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-693178145
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, took a further look and the USE_WAYLAND is just fed into the GLFW build, which makes sense. As I'm using the standard Nix package, I'll remove that option. Looks like the x11 libs are required regardless then.

OSX support uses CoreAudio and some other options. As I don't have ways to test these other platforms, I'm just going to constrain this to Linux / X11.
