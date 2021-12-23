From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: 0.94.2 -> 0.94.3
Date: Thu, 23 Dec 2021 13:32:00 +0000
Message-ID: <151806.c1000307871@nixpkgs.nixlore.dev>
In-Reply-To: <151806@nixpkgs.nixlore.dev>
References: <151806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151806#issuecomment-1000307871
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sound appears to be broken on this version as well (same error as seen in #143572), tested on aarch64-darwin.

Seems like an upstream issue (SDL or QuakeSpasm) - same happens with non-Nix version downloadable at [SourceForge](https://sourceforge.net/projects/quakespasm/files/Mac/QuakeSpasm-0.94.3-osx-SDL2.zip/download).

Investigating.
