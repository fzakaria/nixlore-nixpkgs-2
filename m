From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Fri, 28 May 2021 13:30:44 +0000
Message-ID: <121583.c850420788@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-850420788
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A straightforward way is to put the registryRef (current mktplcRef) or the hash value for one registry into a file, and put other build steps into another file.

Indeed, separating extension registry data and build steps/logic is ideal. I was trying to figure out if there was something else I could missing.

Relating extensions between registries cannot be guaranteed, is prone to errors, won't work. We should just faithfully replicate what actually exist on a registry. And leaving the user on charge of importing from his desired registry.
