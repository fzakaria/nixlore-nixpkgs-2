From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Wed, 11 Oct 2023 02:05:28 +0000
Message-ID: <260299.c1756619940@nixpkgs.nixlore.dev>
In-Reply-To: <260299@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#issuecomment-1756619940
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what I did at first, but on second thought it might be useful to users to be able to specify say ``rocmPackages.meta.rocm-developer-tools`` in whatever flake they're using, that's why I added it. (I.E. a dev environment)
