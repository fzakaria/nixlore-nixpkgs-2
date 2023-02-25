From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.18.0 -> 0.18.1
Date: Sat, 25 Feb 2023 19:00:16 +0000
Message-ID: <218272.c1445182783@nixpkgs.nixlore.dev>
In-Reply-To: <218272@nixpkgs.nixlore.dev>
References: <218272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218272#issuecomment-1445182783
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 218272"` passes for me.

The test suite for this package does relatively wild things but it all should be isolated. Are you sure @wegank you run the build in sandbox? Can't some of your local env influence the result?
