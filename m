From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.package-list: dont report broken packages to Hackage
Date: Sat, 15 Jul 2023 13:18:41 +0000
Message-ID: <243601.c1636763437@nixpkgs.nixlore.dev>
In-Reply-To: <243601@nixpkgs.nixlore.dev>
References: <243601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243601#issuecomment-1636763437
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can simply check if `meta.hydraPlatforms or null == []`.On 15. Jul 2023, at 14:40, Joachim Breitner ***@***.***> wrote:﻿
Should I keep the existing workflow, and extend hackage2tex to put a transitivelyBroken attribute into meta?
Or should I just parse ./pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml directly from ./pkgs/development/haskell-modules/package-list.nix?

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because your review was requested.Message ID: ***@***.***>
