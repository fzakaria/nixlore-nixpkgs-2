From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Sat, 25 Nov 2023 07:00:17 +0000
Message-ID: <244591.c1826234934@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1826234934
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be that I forgot to passthru `requireSigning` and `allowAddonSideload`, so when checked they are both null/falsey. https://github.com/Infinidoge/nixpkgs/commit/759a7cc50e170a1137bb172559b961fa657ecb8a should fix it, testing locally now.
