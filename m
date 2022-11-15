From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rust: discard context of lock file contents
Date: Tue, 15 Nov 2022 16:14:44 +0000
Message-ID: <182980.c1315542019@nixpkgs.nixlore.dev>
In-Reply-To: <182980@nixpkgs.nixlore.dev>
References: <182980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182980#issuecomment-1315542019
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by https://github.com/NixOS/nix/pull/7260, although I'm not sure how to test it. The os-prober test runs fine even without that PR.
