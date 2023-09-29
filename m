From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytui-music is not working on my end
Date: Fri, 29 Sep 2023 13:32:04 +0000
Message-ID: <258033.c1740903937@nixpkgs.nixlore.dev>
In-Reply-To: <258033@nixpkgs.nixlore.dev>
References: <258033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258033#issuecomment-1740903937
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've done some digging on this issue and it looks like it's related to https://github.com/sudipghimire533/ytui-music/issues/35. 

I'll look to add a patch for this as the developer says in that issue they've fixed it (my guess is that it is apart of the `main` tag).

Looking at upstreams tags the latest at this time is the `main` tag. If this does contain a fix it presents a problem of the packages versioning scheme being easy to misunderstand if we were to update to it (which is why a patch is probably the best solution here).
