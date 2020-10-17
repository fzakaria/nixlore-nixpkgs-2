From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: delete
Date: Sat, 17 Oct 2020 15:50:13 +0000
Message-ID: <100770.c711033384@nixpkgs.nixlore.dev>
In-Reply-To: <100770@nixpkgs.nixlore.dev>
References: <100770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100770#issuecomment-711033384
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I see it as a disservice because using an old ns-3 version when a new one is out means accepting simulation bugs which lead to wrong or biased simulation results. One could argue every new version also introduce bugs, but, in my book (and I might be wrong), there is not a single advantage to keep using an old ns-3 version.

Indeed, the ns-3 build system, which heavily relies on waf, seems complex and could be seen as broken. But to me, it seems nobody is /actually/ supporting this package and using it at the same time. Concerning ns-3-dce, I was told it was not really maintained anymore ( https://gitlab.com/nsnam/ns-3-dev/-/issues/91 ) so I didn't expect it to be supported anyway.

But I get your point: if no one works on this package, then its presence is not really diluting the workforce and its presence is not really a problem.
