From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lambdabot: apply upstream patches for GHC 9.0.2 support
Date: Mon, 21 Mar 2022 18:26:56 +0000
Message-ID: <165014.c1074265076@nixpkgs.nixlore.dev>
In-Reply-To: <165014@nixpkgs.nixlore.dev>
References: <165014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165014#issuecomment-1074265076
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your fixes, especially for creating the upstream PR!

1. normally we apply overrides for the current default compiler in configuration-common.nix
2. we prefer applying patches instead of switching to unstable, if possible. Especially in this case where the used commits are not even on upstream master.

Can you change the PR to accommodate that, or explain why that’s not feasible?
