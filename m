From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: init at 0.4.4
Date: Sat, 16 Sep 2023 07:56:06 +0000
Message-ID: <253578.c1722169236@nixpkgs.nixlore.dev>
In-Reply-To: <253578@nixpkgs.nixlore.dev>
References: <253578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253578#issuecomment-1722169236
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `tesseract4`, it seems to work now (added `leptonica` as well, but it seemed to work without it). Also added `wl-clipboard` for Wayland users, but I can't test that myself. This does work now, but on my very janky XMonad it can be a bit weird, and I'll likely have to add some fixes locally to make it neat.

Ideally someone would test this on:
- [ ] Wayland, does the clipboard work?
- [ ] KDE, Gnome, or some mainstream DE.

> For some reasons i also get a normcap.dist package for free ?

I've got no idea why tbh, hopefully some reviewer can look into this.

EDIT: Even if above haven't been tested, it can be reasonably assumed to work.
