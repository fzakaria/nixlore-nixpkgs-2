From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2021.7 -> 1.2021.9
Date: Thu, 14 Oct 2021 08:57:38 +0000
Message-ID: <134160.c943155494@nixpkgs.nixlore.dev>
In-Reply-To: <134160@nixpkgs.nixlore.dev>
References: <134160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134160#issuecomment-943155494
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For single package updates you should use nix-update imo.

If you use flakes you just need to run `nix run nixpkgs#nix-update -- --format --build --commit plantuml` in a new branch on nixpkgs.
