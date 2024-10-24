From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Thu, 24 Oct 2024 00:32:33 +0000
Message-ID: <209545.c2433902109@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-2433902109
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I wouldn't rely on `steam-run`, personally.

With regards to the license, I think we should avoid storing the license in the Nix store. It would also present problems with Hydra - I think.

Let me get back to Codeweavers, and ask how they would proceed with license storage, and the `lib32` licenses. A major blocker is that Crossover, oob, uses the host system's package manager to install dependencies. Nix being Nix, we can't work that way.
