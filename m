From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osu-lazer: 2020.714.0 -> 2020.725.0
Date: Fri, 24 Jul 2020 07:50:30 +0000
Message-ID: <93726.c663394032@nixpkgs.nixlore.dev>
In-Reply-To: <93726@nixpkgs.nixlore.dev>
References: <93726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93726#issuecomment-663394032
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93726"`.
Builds and runs fine.

I would have an issue with the executable name which is `osu\!` ... we should change it to `osu` or `osu-lazer`
