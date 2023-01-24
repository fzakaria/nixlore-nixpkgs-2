From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime-music: remove python-Levenshtein
Date: Tue, 24 Jan 2023 14:12:52 +0000
Message-ID: <212425.c1402016101@nixpkgs.nixlore.dev>
In-Reply-To: <212425@nixpkgs.nixlore.dev>
References: <212425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212425#issuecomment-1402016101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In #208232 python-Levenshtein was removed.
> 
> It was a duplicate package, use `levenshtein` instead.

It is already using levenshtein. That's why this change is very misleading. Just replace python-Levenshtein with Levenshtein.
