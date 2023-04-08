From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.volar: init at 1.6.3
Date: Sat, 08 Apr 2023 21:48:24 +0000
Message-ID: <190921.c1500983420@nixpkgs.nixlore.dev>
In-Reply-To: <190921@nixpkgs.nixlore.dev>
References: <190921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190921#issuecomment-1500983420
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To make this more maintainable you could move it out of nodePackages and use fetchNpmDeps

I have tried that, but as @winterqt mentioned, it ended up not working. Don't remember the exact details of the issue, but I mostly tossed it up to the package using pnpm rather than npm at the time.

I'm giving this another rebase rn. It should be done within an hour.
