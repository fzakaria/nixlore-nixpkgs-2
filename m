From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg20: drop
Date: Wed, 22 Jul 2020 09:51:45 +0000
Message-ID: <93545.c662358601@nixpkgs.nixlore.dev>
In-Reply-To: <93545@nixpkgs.nixlore.dev>
References: <93545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93545#issuecomment-662358601
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that this is not a relevant enough change to warrant documentation in the release notes. This version was only used in one package, because it specifically checked for a version, but supporting anything newer didn't require any actual code changes in that package's source code.

It's also been unsupported upstream for years and the only reason that it wasn't dropped is probably that everyone collectively forgot it existed. IMHO the alias is enough. 

(And yes, I admit it, I also really don't want to write XML.)
