From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs is a mess
Date: Fri, 25 Dec 2020 08:23:19 +0000
Message-ID: <107539.c751206935@nixpkgs.nixlore.dev>
In-Reply-To: <107539@nixpkgs.nixlore.dev>
References: <107539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107539#issuecomment-751206935
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support the idea of having a cleaner structured interface like that.
As mentioned already, this would allow to easily walk just the "proper" packages for `packages.json`, but also make things like wrapper functions and the like more easily discoverable. Currently things are very hard to find, especially if you don't even know they exist in the first place (thinking of `wrapMpv` and friends).
