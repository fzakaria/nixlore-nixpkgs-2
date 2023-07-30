From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.20.1-0 -> 1.20.2-0
Date: Sun, 30 Jul 2023 17:36:24 +0000
Message-ID: <246218.c1657227305@nixpkgs.nixlore.dev>
In-Reply-To: <246218@nixpkgs.nixlore.dev>
References: <246218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246218#issuecomment-1657227305
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [nix-update](https://github.com/Mic92/nix-update) can theoretically update the npm deps hash as well. Can you try to make that work instead?

Ok, I think I achieved this by exposing the npmDeps through passthru.
