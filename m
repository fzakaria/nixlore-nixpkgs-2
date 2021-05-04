From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinboard-notes-backup: justStaticExecutables, move overrides
Date: Tue, 04 May 2021 14:24:24 +0000
Message-ID: <121670.c831982936@nixpkgs.nixlore.dev>
In-Reply-To: <121670@nixpkgs.nixlore.dev>
References: <121670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121670#issuecomment-831982936
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good to me, thank you! To be honest I didn’t realize there was a difference between the top-level and haskellPackages versions of the program.

The top-level one is usually a shorthand for convenience and discoverability and we also generally add `justStaticExecutables` as it greatly reduces the download size since no library dependencies need to be propagated (otherwise you are often looking at downloading > 1GB worth of haskell dependencies).
