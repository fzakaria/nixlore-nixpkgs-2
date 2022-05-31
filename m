From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glirc: unbreak
Date: Tue, 31 May 2022 08:43:27 +0000
Message-ID: <175579.c1141849098@nixpkgs.nixlore.dev>
In-Reply-To: <175579@nixpkgs.nixlore.dev>
References: <175579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175579#issuecomment-1141849098
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so it seems to me as if glirc v2.39 depends on an update of irc-core. So I am guessing that we will unbreak glirc only with an upcoming v2.40 release.

Additionally, this makes glirc segfault for me most of the time. So I think we should not merge this.

I am going to contact upstream for those two issues (release of irc-core, seg fault of glirc).

How are we going to proceed here? Should we downgrade glirc to 2.38 or leave it broken until a future 2.40 release?
