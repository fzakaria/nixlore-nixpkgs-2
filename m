From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:41:28 +0000
Message-ID: <244696.c1646265379@nixpkgs.nixlore.dev>
In-Reply-To: <244696@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#issuecomment-1646265379
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another idea: Do we want a separate attrset of grammars that are all pulled from HEAD rather latest-tagged-when-possible?
> 
> (Edit: For the record, I wouldn't use it now that withAllGrammars fixes my problems, but just wanted to throw it out there.)

I don't know what is the usefulness to have outdated grammars only because the grammar maintainers do no more tag them. I agree on the fact pulling HEAD is not the best option, but on the same hand I think we should update them in any case.

So I propose a way to pin a specific revision (commit hash) for some grammars (those which are not tagged regularly), so it can be chosen the  version with some logic behind.


> `vimPlugins.nvim-treesitter.withPlugins` has been updated to also use the pinned grammars, and everything should just work as long as they are supported by nvim-treesitter

Very good
