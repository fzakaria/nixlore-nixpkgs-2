From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvim-treesitter: declarative install of parsers causes errors
Date: Wed, 04 Jan 2023 16:31:17 +0000
Message-ID: <189838.c1371151225@nixpkgs.nixlore.dev>
In-Reply-To: <189838@nixpkgs.nixlore.dev>
References: <189838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189838#issuecomment-1371151225
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So deciding if treesitter is active only based of shine colors isn't the best approach, especially when there are other settings/plugins that may effect the color scheme.
> 
> 
> 
> A better "test" for if treesitter "is working" is to look into something like textobjects(nvim-treesitter-textobjects). A basic test for me(After configuring textobjects) was to try and do visual select a function/inside function and that it is working. 
> 
> 

If you mean manually checking if treesitter is working, there is also `:checkhealth`
