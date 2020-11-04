From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.shellFor: improve documentation
Date: Wed, 04 Nov 2020 00:50:55 +0000
Message-ID: <102598.c721451644@nixpkgs.nixlore.dev>
In-Reply-To: <102598@nixpkgs.nixlore.dev>
References: <102598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102598#issuecomment-721451644
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

-------------------------------------

@harendra-kumar

> Any reasons for preferring one over the other?

The only reason is that I wanted to explicitly document it.  

Also, those `args` are passed to `envFrom`, which is just a `stdenv.mkDerivation`, not `haskellPackages.mkDerivation`.  `stdenv.mkDerivation` doesn't know anything about `doBenchmark` (that's a `haskellPackages.mkDerivation` thing).
