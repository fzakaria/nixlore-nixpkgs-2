From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: Preserve versions
Date: Fri, 22 Jan 2021 19:51:06 +0000
Message-ID: <109815.c765647098@nixpkgs.nixlore.dev>
In-Reply-To: <109815@nixpkgs.nixlore.dev>
References: <109815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109815#issuecomment-765647098
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I never thought that keeping the aliases in sync with the proper "latest version" is going to be a problem. Yes, it's a manual process that *can* go wrong, but I don't think it's likely. And even if it does, then it's pretty easy to detect and to fix. I would not have bother rewriting the entire file; I would have just added three lines for the compiler aliases and probably three more lines to add package set aliases (that re-use the compiler aliases). I kinda prefer simple solutions. That code you've come up with is probably really great, but it's not like many people will be able to read and understand it, which is a bit of a problem because we lock out potential future maintainers from contributing.
