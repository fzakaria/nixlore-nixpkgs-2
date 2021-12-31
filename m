From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-lsp-server: fix aarch64-darwin
Date: Fri, 31 Dec 2021 13:50:20 +0000
Message-ID: <152798.c1003381417@nixpkgs.nixlore.dev>
In-Reply-To: <152798@nixpkgs.nixlore.dev>
References: <152798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152798#issuecomment-1003381417
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How come pyqt5 is needed at all for any platform? I don't see it listed as a dependency in the python-lsp-server repo.
> 
> 
> 
> pyqt5 used in test
> 
> 
> 
> - test https://github.com/python-lsp/python-lsp-server/blob/c14a95e673396d58734968136d4a16dd2fb497de/test/plugins/test_completion.py#L269-L271
> 
> - dependency https://github.com/python-lsp/python-lsp-server/blob/7b98f9f6ccc2338552a325d9f06a4d71198e1dae/setup.py#L69

Ah apologies, ~I looked at HEAD, not the commit that this is building from~
I just completely missed it altogether in the test dependencies
