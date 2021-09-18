From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Sat, 18 Sep 2021 13:06:00 +0000
Message-ID: <138418.c922273945@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-922273945
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think for this to be useful, it would have to work the same [way `nix run` works in unstable Nix](https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-run.html#description), where it falls back when mainProgram isn't defined.

OK; I was thinking of PRing definitions of `mainProgram` where useful, but I guess falling back to the eponymous program is a smarter move.

Is there a way to check whether the file exists and is executable, so I can provide a nicer error message in that case?
