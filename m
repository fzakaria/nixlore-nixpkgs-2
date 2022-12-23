From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Fri, 23 Dec 2022 23:08:34 +0000
Message-ID: <204031.c1364377145@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1364377145
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me, audio (and possibly screen sharing on Wayland) on pipewire doesn't work without `--prefix LD_LIBRARY_PATH : ${libPath}:$out/opt/webcord` in `makeWrapper`.

Wups that's a my bad, I forgot to add that when I added `libPath` :facepalm:.

Adding a `binPath` might be helpful, but I think it's fine to leave that until we need it, as I doubt there will be any other things needed in that way.
