From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Thu, 18 Feb 2021 13:09:38 +0000
Message-ID: <110813.c781332267@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-781332267
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau @omasanori I forgot to disable the intermittent segfaulting Sage test, which masked the fact that a three.js upgrade here broke another Sage test. Apologies for not taking action earlier, I will fix the three.js breakage and disable the other test today.
