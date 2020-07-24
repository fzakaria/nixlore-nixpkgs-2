From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dicts: add support for Danish dictionary
Date: Fri, 24 Jul 2020 10:30:23 +0000
Message-ID: <93651.c663474349@nixpkgs.nixlore.dev>
In-Reply-To: <93651@nixpkgs.nixlore.dev>
References: <93651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93651#issuecomment-663474349
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` locally and installed it locally too without any issue.

Is it failing because of the line: `maintainers = with maintainers; [ louisdk1 ];` ?

If so I'll just remove it.
