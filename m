From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: drop versioned emacsPackages alias
Date: Sun, 23 Oct 2022 22:23:37 +0000
Message-ID: <151829.c1288215074@nixpkgs.nixlore.dev>
In-Reply-To: <151829@nixpkgs.nixlore.dev>
References: <151829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151829#issuecomment-1288215074
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu, no @ncfavier is right, `nix-env` deduplicates the output by derivation, so it always just returns the first of the attributes it encounters.
