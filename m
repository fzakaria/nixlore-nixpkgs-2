From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Wed, 10 May 2023 06:52:15 +0000
Message-ID: <160923.c1541445717@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1541445717
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also was having a similar issue where `xdg-open` wasn't using my defaults. However, the issue ended up unrelated to this. For some reason, bepinex's doorstop was adding the line "Found UnityPlayer, hooking into it instead" to the start of my `.config/mimeapps.list` whenever I launched a game with bepinex modding... I've yet to figure out why the heck it's doing this, but I thought I'd mention it in case it helps someone somehow!
