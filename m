From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 22.05 Feature Freeze
Date: Fri, 15 Apr 2022 13:06:12 +0000
Message-ID: <167025.c1100097247@nixpkgs.nixlore.dev>
In-Reply-To: <167025@nixpkgs.nixlore.dev>
References: <167025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167025#issuecomment-1100097247
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No big changes blocking a release scheduled for Haskell anymore, but we have some prominent failures / regressions due to recent changes (see also https://github.com/NixOS/nixpkgs/issues/167859):

* `hasura-graphql-engine`
* `spago`
* `jl`

Out of those, at least `spago` should probably be fixed for 22.05.
