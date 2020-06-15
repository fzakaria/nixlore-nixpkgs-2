From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: xwayland: Fractional scaling is broken after suspend
Date: Mon, 15 Jun 2020 22:09:24 +0000
Message-ID: <90535.c644415716@nixpkgs.nixlore.dev>
In-Reply-To: <90535@nixpkgs.nixlore.dev>
References: <90535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90535#issuecomment-644415716
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb could you test setting `Xft.dpi: 96` (or to another fixed value)? See:
- https://github.com/swaywm/sway/wiki#after-unplugging-an-external-display-some-applications-appear-too-large-on-my-hidpi-screen
- https://github.com/swaywm/sway/wiki#xwayland-dpi-increases-after-hotplug

If it only affects X11 applications this could potentially fix it.
