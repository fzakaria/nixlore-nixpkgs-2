From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Wed, 20 Jul 2022 21:58:37 +0000
Message-ID: <181512.c1190803460@nixpkgs.nixlore.dev>
In-Reply-To: <181512@nixpkgs.nixlore.dev>
References: <181512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512#issuecomment-1190803460
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 181512` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package blacklisted:
> 25 packages failed to build:
> 5 packages built:

Hmm, the logs don't give me any clue. However it's weird that you have package builds failing that passed on ofborg. Can you try, for example, to build these package on `master` to make sure it's not a problem with your local configuration?

And yeah, `netcoredbg` fails to build due to changes unrelated to this PR. A fix is made in https://github.com/NixOS/nixpkgs/pull/182211
