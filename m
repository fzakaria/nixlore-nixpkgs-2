From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ambiguous choice of setup hooks document location
Date: Thu, 13 Oct 2022 11:52:55 +0000
Message-ID: <195759.c1277490593@nixpkgs.nixlore.dev>
In-Reply-To: <195759@nixpkgs.nixlore.dev>
References: <195759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195759#issuecomment-1277490593
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did I not find "Package setup hooks"...

Non-stdenv hooks shouldn't be documented in the stdenv chapter. I should stop making excuses for myself ;), but this seems like a very reasonable rule.

I think we could either move the hooks that aren't built into stdenv into the new hooks chapter, or we could consider segmenting the documentation by functional subdivisions first and technical subdivisions second. In this case there would be no hooks chapter, but hooks sections in each of the functional units that come with hooks. For example, the Haskell chapter would have a section about the `ghc` hook, we'd have a PostgreSQL chapter that documents the `postgresqlTestHook` (among other things, although not sure which ), etc. Instead of hooks chapters, we could have a hooks index.

@fricklerhandwerk what do you think?
