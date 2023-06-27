From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: allow use of 'generate' argument
Date: Tue, 27 Jun 2023 10:32:07 +0000
Message-ID: <239960.c1609234169@nixpkgs.nixlore.dev>
In-Reply-To: <239960@nixpkgs.nixlore.dev>
References: <239960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239960#issuecomment-1609234169
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It wouldn't if the parser repo does not include generated files.
> 
> I wonder how did you come to fix this, did you have a problem with a specific parser ? just trying to understand how you found the issue.
> 
> The change looks ok to me but I'll let our treesitter expert @figsoda handle the review/merge

Yeah, I want to add a parser for [Wing](https://github.com/winglang/wing/tree/main/libs/tree-sitter-wing) to nixpkgs, but they do not commit their parser.c
