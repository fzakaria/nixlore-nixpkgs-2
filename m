From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 10 Apr 2024 20:45:30 +0000
Message-ID: <243390.c2048406822@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-2048406822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm you do have a point. Here's another argument though: If we introduce a separate eval-time TOML formatter, it could easily deviate from the `pkgs.formats` one, but ideally they should always be consistent with each other. With `pkgs.formats` this becomes much easier because we can easily reuse the interface, docs and tests for both eval-time and build-time generators.
