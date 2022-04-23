From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sat, 23 Apr 2022 23:40:46 +0000
Message-ID: <169296.c1107666204@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1107666204
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao while you're at it, can you upgrade these apps to qt 6.3?

I'd like to keep those in a separate pr, to make this cleaner and guarantee a merge.

> what's the status of qtwebengine? it's not-yet needed, so can be ignored in this PR

 I'll try fixing that.

> > I'm not a fan of qmake, and adding support for it would be a huge burden.
> 
> also there is qmake2cmake.py

According to the qt website this is tailored for qt itself and not applicable for general use if understood correctly. Who would use qmake in a shiny project targeting qt6 anyway.
