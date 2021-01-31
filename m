From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda packages are incompatible with -Werror
Date: Sun, 31 Jan 2021 22:44:43 +0000
Message-ID: <111460.c770464765@nixpkgs.nixlore.dev>
In-Reply-To: <111460@nixpkgs.nixlore.dev>
References: <111460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111460#issuecomment-770464765
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> That would be better, yes. How are the chances for that happening?

I have no idea.

> Actually if you rebuild a Haskell package with cabal with different compiler flags, it will rebuild the package. That's sort of the same what's happening here, isn't it?

Does this propagate into packages though? The problem here is that if I have a file not in the package that depends on the package and I try to compile my file with -Werror, then the Werror propagates to the package and causes a rebuild of the package
