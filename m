From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix the problem of forgotten `runHook {pre,post}*` calls
Date: Wed, 25 Jan 2023 20:01:01 +0000
Message-ID: <175605.c1404157668@nixpkgs.nixlore.dev>
In-Reply-To: <175605@nixpkgs.nixlore.dev>
References: <175605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175605#issuecomment-1404157668
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> break people's code or do a treewide

I don't think my suggestion requires either? Unless you mean that running hooks that were previously not run could break things, but hooks are empty by default so this seems dubious
