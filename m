From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions to replace grahamofborg-eval
Date: Tue, 06 Oct 2020 13:48:47 +0000
Message-ID: <99722.c704281646@nixpkgs.nixlore.dev>
In-Reply-To: <99722@nixpkgs.nixlore.dev>
References: <99722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99722#issuecomment-704281646
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested but I'm not familiar with the inner workings of ofborg. The readme does look very useful though and the rust is nice and readable.
https://github.com/NixOS/ofborg#how-does-ofborg-call-nix-instantiate

What's the vision here?
Can the code in ofborg to pull out package names and safely evaluate (etc) be used as is or can it be pulled out to be used in an action?
https://github.com/NixOS/ofborg/blob/released/ofborg/src/nix.rs#L170-L187
Or would a bunch of this need re-implementing?

Also what's the plan for the chat commands e.g. `@ofborg eval`?
