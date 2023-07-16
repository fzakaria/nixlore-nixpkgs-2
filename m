From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fairscale: remove python ref to ninja
Date: Sun, 16 Jul 2023 23:12:06 +0000
Message-ID: <243773.c1637212637@nixpkgs.nixlore.dev>
In-Reply-To: <243773@nixpkgs.nixlore.dev>
References: <243773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243773#issuecomment-1637212637
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if there is a huge advantage to packaging in nixpkgs, but it tracks upstream, which has a pyproject.toml and specifies its build requirements. pip will then use the newer pyproject.toml code path (I think).
