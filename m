From: "MadDogMayCry0" <MadDogMayCry0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL stopped working in Firefox
Date: Tue, 20 Jun 2023 11:37:42 +0000
Message-ID: <216493.c1598611802@nixpkgs.nixlore.dev>
In-Reply-To: <216493@nixpkgs.nixlore.dev>
References: <216493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216493#issuecomment-1598611802
X-GitHub-Login: MadDogMayCry0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still a problem?

For me yes.. On mesa-amber driver i got the same result on firefox 112
and for glxgears
```vblank_mode=0 glxgears
ATTENTION: default value of option vblank_mode overridden by environment.
intel_do_flush_locked failed: Invalid argument```

glxinfo | grep "OpenGL version"
OpenGL version string: 1.4 Mesa 21.3.9 Amber
