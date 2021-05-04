From: "ydlr" <ydlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 17:10:15 +0000
Message-ID: <121555.c832102230@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-832102230
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before giving any more attention to mix2nix, I am going to:

1. Investigate packages not building with buildMix and buildRebar3. I'll make PRs if I'm successful. Then,
2. Restore build-mix and mix-bootstraper. Expand documentation to reflect that buildMix and buildRebar3 may not always work, or may need customization, and that the fetch-mix-deps / mix-release approach may be more practical in many cases.
