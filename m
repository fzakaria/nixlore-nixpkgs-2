From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnupg: 2.3.7 -> 2.4.0
Date: Fri, 13 Jan 2023 22:16:56 +0000
Message-ID: <207071.c1382455477@nixpkgs.nixlore.dev>
In-Reply-To: <207071@nixpkgs.nixlore.dev>
References: <207071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207071#issuecomment-1382455477
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an opinion on re-introducing `gnupg-2.2`. However, we already missed that boat when we replaced it with 2.3. Thus, I'm in favor of merging this as-is (unless there's some thought that 2.3->2.4 was riskier than 2.2->2.3, but I don't see anyone trying to argue that).

Maybe a separate issue could be opened justifying the re-introduction of gnupg-2.2? In particular, I'd be curious if someone could round up what package other distros give you if you just try to install gpg latest.
