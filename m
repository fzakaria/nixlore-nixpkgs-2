From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk* build requires lots of RAM
Date: Wed, 12 Oct 2022 15:44:45 +0000
Message-ID: <195522.c1276389132@nixpkgs.nixlore.dev>
In-Reply-To: <195522@nixpkgs.nixlore.dev>
References: <195522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195522#issuecomment-1276389132
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I wonder if my laptop just isn't strong enough to build it or something. It seems to chew *a lot* of RAM, enough that I need to shut down wayland just to be able to get this far. But that makes me wonder why it's not being built by Hydra either - there are successful aarch64 builds, but the x86_64 ones just show as "scheduled" o.O

https://hydra.nixos.org/build/195091622
https://hydra.nixos.org/build/195085745
