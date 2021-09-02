From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: use toPythonApplication
Date: Thu, 02 Sep 2021 11:39:27 +0000
Message-ID: <136456.c911573603@nixpkgs.nixlore.dev>
In-Reply-To: <136456@nixpkgs.nixlore.dev>
References: <136456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136456#issuecomment-911573603
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This fixes python issues in nix-shell when using non-default python version.
> 
> Could you further explain what you mean here?

For example, if I want to use `python36` in my `shell.nix` and then I also add `gixy` I'll have two interpreters in my `PATH`. This leads to really hard to debug issues, especially with C-extensions.
