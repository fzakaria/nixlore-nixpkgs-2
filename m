From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3: add rebar3WithPlugins
Date: Thu, 06 May 2021 20:00:04 +0000
Message-ID: <119452.c833820921@nixpkgs.nixlore.dev>
In-Reply-To: <119452@nixpkgs.nixlore.dev>
References: <119452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119452#issuecomment-833820921
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gleber Thanks for providing some background here. I agree, it seems wrong to have `.erl` files in the repo, having the plugin in `rebar3_nix` as a separate project makes sense. 

Regarding the proposed solutions, I expect we will have to gradually move backwards from 5 (where we are now). If we can get a good solution working using 2-4 this would help make the argument to the rebar3 maintainers that our rebar3 patches are worth merging and maintaining.

I still plan to update this PR (and make a PR to `rebar3_nix`), just been a bit short on time lately!
