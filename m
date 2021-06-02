From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix derivations setting `createFindlibDestdir` in `nix-shell`
Date: Wed, 02 Jun 2021 15:23:37 +0000
Message-ID: <121992.c853121123@nixpkgs.nixlore.dev>
In-Reply-To: <121992@nixpkgs.nixlore.dev>
References: <121992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121992#issuecomment-853121123
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @symphorien pointed out, alternatively we could also add a new phase via the setup hook like `autoreconfHook` does:

<https://github.com/NixOS/nixpkgs/blob/1834bc871199fc6583cf270474aacbda9e5127f2/pkgs/build-support/setup-hooks/autoreconf.sh#L1-L7>
