From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/contributing: replace outdated 'nix run' syntax for nixpkgs-review
Date: Sun, 03 Jul 2022 12:25:48 +0000
Message-ID: <177219.c1173073538@nixpkgs.nixlore.dev>
In-Reply-To: <177219@nixpkgs.nixlore.dev>
References: <177219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177219#issuecomment-1173073538
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just keep the non-flakes variants? Those are guaranteed to work as long a person has `NIX_PATH` and people who do not have `NIX_PATH` will know how to make the command work.
