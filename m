From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cleaning up obsolete overrides (8/x)
Date: Sat, 27 Jun 2020 04:34:00 +0000
Message-ID: <91653.c650489792@nixpkgs.nixlore.dev>
In-Reply-To: <91653@nixpkgs.nixlore.dev>
References: <91653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91653#issuecomment-650489792
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svmhdvn I think if you rebase you might need to re-run the ofborg checks:

@GrahamcOfBorg build haskellPackages.terminal-progress-bar
@GrahamcOfBorg build haskellPackages.lifted-base
@GrahamcOfBorg build haskellPackages.case-insensitive
@GrahamcOfBorg build haskellPackages.lens
