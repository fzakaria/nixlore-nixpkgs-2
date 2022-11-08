From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use ffmpeg-headless where applicable.
Date: Tue, 08 Nov 2022 09:08:12 +0000
Message-ID: <197304.c1306868849@nixpkgs.nixlore.dev>
In-Reply-To: <197304@nixpkgs.nixlore.dev>
References: <197304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197304#issuecomment-1306868849
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >   
> > I would test everything else more thoroughly, but my computer doesn't really have the chops to rebuild 5000+ packages.

Confirmed, I've just tried building my system with this, but rebased on current unstable. It keeps OOM'ing on `qtwebengine`, and `chromium`, of which I'm not surprised.
