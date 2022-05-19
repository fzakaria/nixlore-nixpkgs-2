From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noisetorch: remove
Date: Thu, 19 May 2022 04:10:23 +0000
Message-ID: <173571.c1131180355@nixpkgs.nixlore.dev>
In-Reply-To: <173571@nixpkgs.nixlore.dev>
References: <173571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173571#issuecomment-1131180355
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked specifically about the source (not binaries): https://github.com/lawl/NoiseTorch/issues/256#issuecomment-1130760229, and [the author says he doesn't know when the compromise happened or which commits might be affected](https://github.com/lawl/NoiseTorch/issues/254#issuecomment-1130904396). The releasing of the keys was just to make a point. I think it is better to drop the package than risk introducing some sort of vulnerability to the unsuspecting user. And perhaps reintroduce when volunteers have finished auditing...

Readme also says: "At least one of my sytems has probably been compromised, dont use the source either. One could hide things in a large diff."
