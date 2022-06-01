From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: 2.8.2.0 -> 2.8.3.0
Date: Wed, 01 Jun 2022 16:26:48 +0000
Message-ID: <168341.c1143834757@nixpkgs.nixlore.dev>
In-Reply-To: <168341@nixpkgs.nixlore.dev>
References: <168341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168341#issuecomment-1143834757
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not debating whether they are available _at all_, rather whether they are available in a timely fashion. The former may be the case, but the latter is not. There is a varying amount of delay between skarnet releasing software and the corresponding man pages package being updated by flexibeast.

This means that there will be situations going forward due to your change where we either a) have to delay an update to wait for the man pages (bad) or b) ship an update with outdated documentation in a way that is not transparent to users (also bad).

> Having manpages where people expect them is a good thing.

Well, tell that upstream…
