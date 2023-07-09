From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix python relax deps hook
Date: Sun, 09 Jul 2023 21:04:58 +0000
Message-ID: <242529.c1627824497@nixpkgs.nixlore.dev>
In-Reply-To: <242529@nixpkgs.nixlore.dev>
References: <242529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242529#issuecomment-1627824497
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Root cause was: `Version number normalised: '15.0.0-dev' -> '15.0.0.dev0' (see PEP 440)`

`version=15.0.0-dev` is not part of the filename anymode

Not fixed by this PR.
