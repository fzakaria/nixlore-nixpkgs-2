From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: null package
Date: Sun, 22 May 2022 21:13:19 +0000
Message-ID: <174032.c1133982259@nixpkgs.nixlore.dev>
In-Reply-To: <174032@nixpkgs.nixlore.dev>
References: <174032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174032#issuecomment-1133982259
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The initial use-case is when doing nix-shell wrappers that cause problems if it doesn't specify any `-p` flag so one could `-p null`

But this already works, because you can just put the literal `null` value into `buildInputs`.  I use it regularly and lots of nixpkgs depends on it working.  I also learned the other day that you can just `nix-shell -p` to get a shell with no dependencies.
