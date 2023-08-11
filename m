From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Fri, 11 Aug 2023 19:13:33 +0000
Message-ID: <248278.c1675248750@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1675248750
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's useful, here's the backtrace that (I think) originates from home-manager.

Correct. Specifically it is triggered via the manual which is generated from the options.

 - Nix `master` may help get the relevant attr reflecting the option path, inside the intermediate json file https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1673969334



> should I expect `--show-trace` to include _some_ line from my own `*.nix` files?

It depends. You'd have to declare an option in such a file instead of just defining values.
