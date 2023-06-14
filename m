From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghcWithPackages: fix dylib path issues of the boot libraries for GHC 9.6.
Date: Wed, 14 Jun 2023 16:04:15 +0000
Message-ID: <224542.c1591553098@nixpkgs.nixlore.dev>
In-Reply-To: <224542@nixpkgs.nixlore.dev>
References: <224542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224542#issuecomment-1591553098
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also started getting the missing dynamic libraries warnings on mac after bumping to 9.6. Cabal build also spits out some ld warnings.
Can confirm this fixed both issues for me.
