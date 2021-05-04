From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: provide a better error message when "imports" contains a list
Date: Tue, 04 May 2021 02:25:06 +0000
Message-ID: <114955.r650847308@nixpkgs.nixlore.dev>
In-Reply-To: <114955@nixpkgs.nixlore.dev>
References: <114955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114955#pullrequestreview-650847308
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> This error can be resolved by appending the list of imported modules to the `imports' attribute.
> For instance: `imports = [ ] ++ modules`.

This sounds confusing.

How about instead just

> Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${showDefs defs}
