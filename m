From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_16: alias to julia_16-bin
Date: Tue, 18 May 2021 07:40:03 +0000
Message-ID: <123395.c842935362@nixpkgs.nixlore.dev>
In-Reply-To: <123395@nixpkgs.nixlore.dev>
References: <123395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123395#issuecomment-842935362
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I suppose there's a valid discussion to be had here. Personally, I don't have any association with non-`-bin` attributes being source builds. My thinking is that the majority of users want to use something that "just works" and secondarily want to use the latest possible version. In julia-land it seems like a lot of progress is made in the 1.x releases, so I don't know of anyone still using julia 1.0.x. So the `julia_16` attribute would be handy to that crowd IMHO. At the end of the day, it doesn't matter tooooooo much assuming we have good documentation about which ones to use etc etc.

(Also, either way we should mark `julia_15` as broken or remove it altogether!)
