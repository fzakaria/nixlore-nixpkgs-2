From: "jozuas" <jozuas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] awscli: fix
Date: Sun, 02 Jan 2022 11:05:49 +0000
Message-ID: <153136.c1003698438@nixpkgs.nixlore.dev>
In-Reply-To: <153136@nixpkgs.nixlore.dev>
References: <153136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153136#issuecomment-1003698438
X-GitHub-Login: jozuas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nimbo` will need to be addressed as well
> 
> No thanks. `awscli` shouldn't have been in its `propagatedBuildInputs` in the first place because awscli is not a Python module. It also looks like it's not actually used anywhere by nimbo: https://github.com/nimbo-sh/nimbo/search?q=awscli cc @alexeyre @jozuas

Nimbo does use `awscli`, it's just that the search query example is not accurate - `awscli` is available as `aws` once installed.
