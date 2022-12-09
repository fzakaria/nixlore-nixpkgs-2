From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/manual: document kernel backporting policy and implications of it
Date: Fri, 09 Dec 2022 10:39:06 +0000
Message-ID: <204780.c1344138018@nixpkgs.nixlore.dev>
In-Reply-To: <204780@nixpkgs.nixlore.dev>
References: <204780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204780#issuecomment-1344138018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that the manual makes no mention of ZFS, and given the issues that using latestCompatibleLinuxPackages, should this really be the first option that we give to users

That's a good point. Pushed a commit to do that.

> Ideally, this behavior would actually be integrated in latestCompatibleLinuxPackages, while previous meaning could be kept under a compatibility alias and documented that is only meant for use by advanced users.

I think that this makes it even harder to predict which kernel you'll end up with. By default you should always et a longterm kernel (as it's the case currently).

I think that this PR is ready now. If you'd like to propose such a behavior, feel free to open another PR :)
