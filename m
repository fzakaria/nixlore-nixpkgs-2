From: "retblast" <retblast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Sat, 27 Jun 2026 17:15:23 +0000
Message-ID: <126590.c4819624908@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-4819624908
X-GitHub-Login: retblast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could system.replaceDependencies.replacements work for the workaround, to avoid having to recompile pretty much the entirety of plasma?
> > NVM: it build faster than I thought
> 
> I'm not really sure how exactly system.replaceDependencies.replacements works, but if it works any near the way it sounds, then I think this can be a good workaround.

The thing is that I dont really know if the changes are plug and play (so that they can be used in that) or require the recompilation of a big chunk of the plasma stack.
