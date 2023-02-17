From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 14:18:17 +0000
Message-ID: <209586.c1434713050@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434713050
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about changing from
> 
> > throw "python-language-server is no longer maintained, use the python-lsp-server community fork instead."
> 
> to
> 
> > throw "python-language-server reached end-of-life and was removed from Nixpkgs. Consider using python-lsp-server instead."
> 
> (`python-lsp-server` is not a community fork of the `python-language-server` in question)

I feel like that's a bit too long, I'd use the alias 2 lines below as a reference and do something like this instead:
`python-language-server has been removed as it is no longer maintained. Use e.g. python-lsp-server instead`
