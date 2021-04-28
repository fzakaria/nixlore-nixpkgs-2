From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Wed, 28 Apr 2021 14:27:44 +0000
Message-ID: <121027.c828501345@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-828501345
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We expect people to format commit messages a certain way, we expect ofborg to pass eval, we (usually) expect builds to pass.
> 
> Why is not introducing whitespace, trailing newlines and tabs such an inconvenience?

Good question. We already specify too many rules, so adding extra ones means we have to be conscious that each rule adds cognitive and work overhead to each contribution.

Having extra whitespace has absolutely no downsides development-wise. If it disturbs people where the editor highlights trailing whitespace, disable that and you're done.

> Is that a better experience for contributors, having some people asking for fixes and others ignoring it?

Reviewers shouldn't nitpick.
