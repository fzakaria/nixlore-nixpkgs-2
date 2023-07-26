From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package sets within derivations (i.e. `python3.pkgs`) are not spliced
Date: Wed, 26 Jul 2023 07:20:05 +0000
Message-ID: <211340.c1651120899@nixpkgs.nixlore.dev>
In-Reply-To: <211340@nixpkgs.nixlore.dev>
References: <211340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211340#issuecomment-1651120899
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3: Discourage using package sets like `python3.pkgs` "directly"

I think about 8 years ago I introduced this and it has been a clear mistake. Since then this pattern was copied throughout. We should indeed go to `pythonPackages` and also move the helpers such as `buildEnv` and `withPackages` into the package set, like haskell already had before.
