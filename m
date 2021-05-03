From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Mon, 03 May 2021 21:54:39 +0000
Message-ID: <121522.c831559596@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#issuecomment-831559596
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, it's slightly concerning that so many manual deps aren't needed anymore, but I built it myself and it seems to work.
> 
Yeah, I thought the same, the build passing with almost all of the manual deps removed is kind of suspicious. I didn't build on darwin/macos, maybe some of them are needed there?

> All the other changes look great, thanks!

Thanks! :)





> Err actually, I just read over the discussion on the initial PR and I think there is the possibility of runtime issues due to those missing deps. I think we should hold off until it's been tested a little more thoroughly at runtime. I haven't had a chance to try yet.
> 
> PR here: #85930

Ah, that seems helpful! Though the old discussion is kind of hard to follow for me. What would you suggest as a way forward? I'll keep running this PR as my `python-language-server` since I need Python 3.9 support, so I might be able to spot/debug issues that pop up. I could also just add in the dependencies I took out, but maybe there are new ones missing after the update. I'm not really familiar with dotnet development, so don't really know how (build-&runtime-)dependencies work.
