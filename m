From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.5.2 -> 1.7.1
Date: Mon, 01 Aug 2022 20:19:53 +0000
Message-ID: <184147.r1057807210@nixpkgs.nixlore.dev>
In-Reply-To: <184147@nixpkgs.nixlore.dev>
References: <184147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184147#pullrequestreview-1057807210
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `python39Packages.xgboost` which for some reason now requires the usual `export HOME=$(mktemp -d)` in `preCheck`.  I can add this in a separate PR.
