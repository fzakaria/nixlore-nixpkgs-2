From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gammastep: init at 2.0.1
Date: Mon, 03 Aug 2020 16:12:28 +0000
Message-ID: <94565.c668109618@nixpkgs.nixlore.dev>
In-Reply-To: <94565@nixpkgs.nixlore.dev>
References: <94565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94565#issuecomment-668109618
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did test this successfully on Sway now. Gammastep is now recommended in the Sway wiki as Redshift replacement (instead of the previous fork (`redshift-wlr`)):
- https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives
- https://github.com/swaywm/sway/wiki#redshift-equivalent

@globin @yegortimoshenko mind if I reuse the `mkRedshift` for this? It seemed to make sense for now as the expression is quite complex and `gammastep` is a fork of `redshift`.

And we can probably replace `redshift-wlr` with `gammastep` in the future but I wouldn't do it right away.
