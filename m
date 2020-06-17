From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Wed, 17 Jun 2020 15:36:23 +0000
Message-ID: <90152.c645450570@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-645450570
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it needed specific patches in xserver when it first came out. I believe there is support for EGLStreams with prime sync but I'm not too sure on Wayland/Sway specifics tidbits.

Documentation for prime offload doesn't seem to mention any Wayland support from what I can find.
