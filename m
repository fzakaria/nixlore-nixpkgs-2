From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Tue, 03 Oct 2023 06:37:52 +0000
Message-ID: <258680.c1744299366@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1744299366
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary of discussion on Matrix with uep, Raito and others regarding this: our first goal is to get a Hydra run of all the tests with this PR applied. Then we can start fixing ones we know of and apply this change by default to all tests for the 23.11 release.

In 24.05 we may be able to roll this out to all systems, and it will plausibly cause some breakage. Another suggestion was to apply it to all systems right after branch-off; this seems also plausible.
