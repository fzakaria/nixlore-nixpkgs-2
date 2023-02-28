From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix editorconfig action
Date: Tue, 28 Feb 2023 19:39:06 +0000
Message-ID: <218853.c1448754107@nixpkgs.nixlore.dev>
In-Reply-To: <218853@nixpkgs.nixlore.dev>
References: <218853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218853#issuecomment-1448754107
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the "right" solution for now: https://github.com/NixOS/nixpkgs/pull/218858

We can chase the actual issue upstream (namely, `~/.nix-profile/bin` not existing in `$PATH`).
