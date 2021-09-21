From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rPackages.R_cache: fix build
Date: Tue, 21 Sep 2021 12:14:18 +0000
Message-ID: <129746.r759663704@nixpkgs.nixlore.dev>
In-Reply-To: <129746@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746#pullrequestreview-759663704
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is great, we can resolve a bunch of failing builds with this. Can you squash down to two commits fixing:

1. the typo
2. introducing the home override?

The original R_cache package is fixed in a different way and so can be removed from the packagesRequiringHome list, but there are others with this issue that can be used for testing (e.g., `R_filesets`).
