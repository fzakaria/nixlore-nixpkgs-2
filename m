From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet 3.1 is EOL
Date: Thu, 05 Jan 2023 22:35:21 +0000
Message-ID: <202572.c1372879442@nixpkgs.nixlore.dev>
In-Reply-To: <202572@nixpkgs.nixlore.dev>
References: <202572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202572#issuecomment-1372879442
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The replacement for `python-language-server` is [`python-lsp-server`](https://github.com/python-lsp/python-lsp-server).
> 
> There are currently 2 packages that depend on `python-langauge-server` in nixpkgs:
> 
> * [`pyls-mypy`](https://github.com/tomv564/pyls-mypy)
> * [`pyls-black`](https://github.com/rupert/pyls-black)
> 
> Both of those packages currently have upstream PRs to migrate from `python-language-server` to `python-lsp-server`:
> 
> * [Depend on python-lsp-server tomv564/pyls-mypy#52](https://github.com/tomv564/pyls-mypy/pull/52)
> * [Move to pylsp rupert/pyls-black#37](https://github.com/rupert/pyls-black/pull/37)
> 
> Once those PRs are merged, and they are updated in nixpkgs, we can remove `python-language-server`. 

Looking into pyls-mypy and pyls-black, both seem to be unmaintained (former having the most recent commit in 2020 and latter in 2021).

Don't know if we should put much hope in having them move over to the maintained LSP.

UPDATE: Both seem to depend on [palantir's language server](https://github.com/palantir/python-language-server) which is Python-only, not microsoft's.
