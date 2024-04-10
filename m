From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `allowUnfreePredicate` is not respected with the `burpsuite` package
Date: Wed, 10 Apr 2024 20:06:07 +0000
Message-ID: <238466.c2048350064@nixpkgs.nixlore.dev>
In-Reply-To: <238466@nixpkgs.nixlore.dev>
References: <238466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238466#issuecomment-2048350064
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.getName pkgs.burpsuite` results in `"burpsuite"`, so that's the string to use in the predicate.

If it's still not working, then you either have multiple predicates, or the nixpkgs instance is configured in such a way to ignore the config you provided.
