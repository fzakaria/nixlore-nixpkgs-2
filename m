From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 13:16:22 +0000
Message-ID: <186834.c1217997298@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#issuecomment-1217997298
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've done some digging for the origin of the `stable -> legacy_390` alias, apparently it was originally there because the stable branch was an explicit other option. 
This was changed in #73167 and I'm not exactly sure why.

I propose reverting my changes to the `stable` alias and instead introduce a `latest` package that acts as the "New Feature Branch" version of the driver, leaving `stable` as just an alias.
