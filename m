From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: randomize VM tmp state dir name
Date: Thu, 18 Jun 2020 15:04:11 +0000
Message-ID: <90663.c646079401@nixpkgs.nixlore.dev>
In-Reply-To: <90663@nixpkgs.nixlore.dev>
References: <90663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90663#issuecomment-646079401
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implemented this solution there: https://github.com/NinjaTrappeur/nixpkgs/commit/052e4f5a906b37009df7ff344cc68ffb3e8db7a4

@domenkozar good suggestion, I used this together with `-K` to reflect nix-build's behaviour.

@mmilata good point regarding the doc. Updated. I also added a line to the release note about this behaviour's change.

Could we re-open this PR to talk about these changes?
