From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{6,8}: work around output cycles on aarch64-darwin
Date: Sat, 04 Nov 2023 17:46:26 +0000
Message-ID: <258280.c1793505952@nixpkgs.nixlore.dev>
In-Reply-To: <258280@nixpkgs.nixlore.dev>
References: <258280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258280#issuecomment-1793505952
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes correct.

This PR here specifically fixes the issue of https://github.com/NixOS/nixpkgs/issues/140774 for GHC 9.6 This was also applied for GHC 9.4 via https://github.com/NixOS/nixpkgs/issues/220647
