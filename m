From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Wed, 06 Jan 2021 04:39:31 +0000
Message-ID: <104349.c755073360@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-755073360
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jkachmar Do you want to try sending cdepillabout@47d19be as a PR to nixpkgs?  It would be great if you could add a little documentation about what is going on, and maybe give some motivation in a comment for why someone would want to use the additional option.

Once we merge it into the `haskell-updates` branch, I imagine it would be fine to also backport to 20.09 (assuming it wouldn't break anything for most people).
