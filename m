From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 10 Apr 2024 21:00:16 +0000
Message-ID: <243390.c2048427475@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-2048427475
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we introduce a separate eval-time TOML formatter, it could easily deviate from the `pkgs.formats` one, but ideally they should always be consistent with each other.

Even if it's true, it's about a possible future design option, not paticularly about `lib.generators.toTOML`. I would consider `lib.generators` as the *current* best practice. I think exploring a better design option that deprecates `lib.generators` would require RFC process. It should not prevent this PR from being merged at the moment.
