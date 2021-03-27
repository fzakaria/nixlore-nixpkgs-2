From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.vector broken
Date: Sat, 27 Mar 2021 23:27:11 +0000
Message-ID: <117792.c808816849@nixpkgs.nixlore.dev>
In-Reply-To: <117792@nixpkgs.nixlore.dev>
References: <117792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117792#issuecomment-808816849
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vector` builds on `haskell-updates` again, so this should be fixed whenever #116965 is merged. We are currently waiting on hydra finishing the channel bumps for the OpenSSL security update.
