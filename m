From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Mon, 03 May 2021 08:41:26 +0000
Message-ID: <121027.c831115622@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-831115622
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also provide a suggested pre-commit-hook for nixpkgs. This might honestly be the best way to approach this:
> 
> * We can run this one-on-one in the github actions check that currently checks editorconfig
> * We can add more things to this down the line (think nixpkgs-fmt, but also if we decide all python files should be formatted with `black` in two years)
> * We have an easy way to explain "do this and the check won't trigger" no matter what editor people are using.

I agree, but I'd like to suggest reducing the scope to get us started. We can work on improving the developer experience once we have the formatting in place.
