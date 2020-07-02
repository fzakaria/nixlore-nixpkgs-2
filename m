From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Thu, 02 Jul 2020 20:56:52 +0000
Message-ID: <92078.r442013882@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#pullrequestreview-442013882
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test in `hepmc3`.

Regarding your "root: don't propagated python interpreter" commit. You remove the explicit `python` dependency, which means that you treat interpreter propagation as a useful feature that we should rely on, but then you remove `pythonPackages.numpy` from `propagatedBuildInputs` and motivate that by saying that the users will not expect interpreter to be propagated. I would really like some clarification on what is our stance on interpreter propagation before starting changing things back and forth.
