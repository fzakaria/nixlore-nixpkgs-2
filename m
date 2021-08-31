From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Tue, 31 Aug 2021 17:02:22 +0000
Message-ID: <136101.c909418730@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-909418730
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the patch: I can apply it if you insist, but for me, it looks like an overengineering. I don't think that "oni2Packages" category is needed: there will be only to packages there at best. Maybe only one.

About Wayland: could you restart your computer and try running Oni2 with SDL_VIDEODRIVER being unset?
I don't know why, but in my case Oni2 becomes utterly broken after the first run with `SDL_VIDEODRIVER` being set and does not react at any further attempts to fix the environment ­— even stops working in pure shell. Maybe something related to `/tmp/`...
