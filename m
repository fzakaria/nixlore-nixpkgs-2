From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-hcloud: init at 1.20.4
Date: Sat, 08 Feb 2025 18:38:34 +0000
Message-ID: <257331.c2645896974@nixpkgs.nixlore.dev>
In-Reply-To: <257331@nixpkgs.nixlore.dev>
References: <257331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257331#issuecomment-2645896974
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebased, applied code review suggestions. Note that this PR is using pulumi-hcloud **1.20.4** instead of the latest 1.21.2 because newer versions require pulumi ≥ 3.142.0 and we have 3.122.0 in Nixpkgs.

This has a merge conflict with the python package, which was updated to 1.21.2, two weeks ago in 9645ba516b6f83729a865ecfec89a903fd7720e8 (@mweinelt).

Not sure how to best proceed here.
