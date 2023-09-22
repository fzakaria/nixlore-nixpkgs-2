From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: add wrapGAppsHook dependency
Date: Fri, 22 Sep 2023 23:10:39 +0000
Message-ID: <256741.c1732116305@nixpkgs.nixlore.dev>
In-Reply-To: <256741@nixpkgs.nixlore.dev>
References: <256741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256741#issuecomment-1732116305
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know a lot about the wrappers, but I think I've seen double-wrapping solved with `makeWrapperArgs`.
> 
> We might also be able to get rid of the wrappers for `streamdeckc`.

Good catch, I looked at other examples in nixpkgs and added a makeWrapperArgs for gappsWrapperArgs, and it seems it removed the wrappers while still allowing the package to work here. Can you test it on your end as well to see that it still works correctly?
