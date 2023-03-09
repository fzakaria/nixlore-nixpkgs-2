From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.rust-lang.rust-analyzer: 0.3.1059 -> 0.3.1426
Date: Thu, 09 Mar 2023 16:32:32 +0000
Message-ID: <216246.c1462371918@nixpkgs.nixlore.dev>
In-Reply-To: <216246@nixpkgs.nixlore.dev>
References: <216246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216246#issuecomment-1462371918
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though looking through those commits, sometimes packages are added manually to node-packages.json. Maybe that's what I should do in this case? 

That is how I would do it. A discrete PR for JS, one commit for adding package, one for bumping JS packages globally.

> `node-packages`' `generate.sh` previously picked up on the new `rust-analyzer` dependency without me touching that file though.

I don't know what happened. Sorry.
