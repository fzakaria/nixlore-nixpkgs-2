From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Mon, 22 Nov 2021 18:55:27 +0000
Message-ID: <146568.c975823801@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-975823801
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re: Whether to have just one `yambar`, or both it and `yambar-wayland`... If yambar is compiled with both X11 and wayland, i then when you try to use it on wayland, the yambar will tile rather than appearing at the top of the screen as expected. So for the time being I feel it's best to keep the `yambar-wayland` package (which skips the X11 stuff). I will check upstream and see if there's a compilation flag or something like that we can use to avoid this problem.

This problem seems to have vanished, probably an error on my part.

I have now made it so that `yambar` compiles with both X11 and Wayland support, but you can disable either if you wish.

`yambar-wayland` is gone.
