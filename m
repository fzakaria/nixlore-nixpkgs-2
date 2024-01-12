From: "emilioziniades" <emilioziniades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cooklang-chef
Date: Fri, 12 Jan 2024 21:26:02 +0000
Message-ID: <260025.c1889969729@nixpkgs.nixlore.dev>
In-Reply-To: <260025@nixpkgs.nixlore.dev>
References: <260025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260025#issuecomment-1889969729
X-GitHub-Login: emilioziniades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @stusmall , thanks for the script! Cooklang-chef is a little weird because it has a pnpm ui library and I'm struggling to get pnpm working with nix.

In any case, I see that cook-cli is the offical supported one, and cooklang-chef is a third party tool. After reviewing, I actually think cookcli is the one that should go into nixpkgs.

> unforuntately I don't have to time to take on the upstream it.

Not a problem, with your blessing I will put together a PR based on your script above.

Closing this ticket and will re-open another one for cookcli.
