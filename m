From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not start when using nvidia Wayland
Date: Tue, 30 Nov 2021 10:23:44 +0000
Message-ID: <148000.c982496773@nixpkgs.nixlore.dev>
In-Reply-To: <148000@nixpkgs.nixlore.dev>
References: <148000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148000#issuecomment-982496773
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick thoughts:
- the glutin issue sorta predates the GBM nvidia driver so I'm not sure if or how much its relevant, plus, we have the commit in our `egl-wayland`, so that also shouldn't be an issue.
- something(s) are still not quite right. `eglinfo` shows X11 (Xwayland) not working (maybe this is Sway though, idk)
