From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Fri, 11 Mar 2022 10:56:06 +0000
Message-ID: <163443.c1065002027@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1065002027
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to remove `isDerivation` from the `check` as it's a special case of `isStorePath`, but this causes errors when evaluating the manual because of the `scrubDerivations` logic

So not quite a subtype then.

> Anyway, this is probably not for this PR.

I agree. It would seem nice, but it doesn't seem to solve a real world problem anyway. I'd just leave it be.
