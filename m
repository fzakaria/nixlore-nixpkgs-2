From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Mon, 22 Aug 2022 16:49:42 +0000
Message-ID: <187900.c1222628560@nixpkgs.nixlore.dev>
In-Reply-To: <187900@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#issuecomment-1222628560
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an extra comment, though. This has a Makefile and it's also a script; so I'm not sure whether I should use `makeWrapper`, or even use `dontBuild = true;`, but with them removed, it still works either way. I'd appreciate suggestions about that as well. Also, a person told me that I might need to use some propagated inputs thing, but it still works fine by just using `buildInputs`. If you can see any better way to do this, I'm all ears!
