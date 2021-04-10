From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-updates haskellPackages.lzma hydra build fail
Date: Sat, 10 Apr 2021 20:09:08 +0000
Message-ID: <118996.c817195965@nixpkgs.nixlore.dev>
In-Reply-To: <118996@nixpkgs.nixlore.dev>
References: <118996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118996#issuecomment-817195965
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an issue on `master`, right? So it should be good enough if we regenerate the package set with that patch before the merge on friday, so we don't break cachix which is working currently.
