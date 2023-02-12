From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: use nix-update-script
Date: Sun, 12 Feb 2023 15:25:11 +0000
Message-ID: <215911.r1294730633@nixpkgs.nixlore.dev>
In-Reply-To: <215911@nixpkgs.nixlore.dev>
References: <215911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215911#pullrequestreview-1294730633
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> tested the update script and npmDepsHash changed, but got the same result using the original update script so this is probably not an issue with nix-update-script

It is actually a non-determinism issue in prefetch-npm-deps that this package triggered (but didn't actually become noticeable until after a Rust update). See #214454 for the fix

Given you left the hash the same, this PR looks good to me, though. Thank you! ❤️

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
