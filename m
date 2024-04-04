From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Thu, 04 Apr 2024 20:35:52 +0000
Message-ID: <153386.c2038162946@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-2038162946
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxij's recent work

... #49862 was born in 2018. It will go to school this year.

To be a bit more serious, though, yes, this appears to want to do exactly the same thing my PR does, motivation here is part of my motivation there, and I got exactly the same pushback on it.

Though, I did recently propose a solution to make everyone happy by adding a `nixpkgs.config` option so Hydra can have its `*-source` and developers can have all those sources named prettily in `/nix/store` and force rebuilds on revision change, exactly as here, yes.
