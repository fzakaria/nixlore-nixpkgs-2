From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages fourmolu 0.10.0.0 -> 0.10.1.0
Date: Tue, 18 Apr 2023 12:54:13 +0000
Message-ID: <226836.c1513072946@nixpkgs.nixlore.dev>
In-Reply-To: <226836@nixpkgs.nixlore.dev>
References: <226836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226836#issuecomment-1513072946
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmcl Sorry, that I dropped the bugfix.

The rebase doesn’t look right. You rebased some stuff from master which currently isn’t in haskell-updates onto haskell-updates. Can you put this PR into draft mode, change the base to go to haskell-updates and fix your branch?

I wouldn’t worry about hls too much. Let’s merge this into haskell-updates and wait for hydra to confirm that it works. I don’t expect this minor update to be an issue.
