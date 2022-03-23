From: "jnsh" <jnsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20211018 -> 20220223
Date: Wed, 23 Mar 2022 16:49:38 +0000
Message-ID: <165216.c1076563997@nixpkgs.nixlore.dev>
In-Reply-To: <165216@nixpkgs.nixlore.dev>
References: <165216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165216#issuecomment-1076563997
X-GitHub-Login: jnsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the build error: `pkg-config`, `optipng` and `gtk3` aren't required as build dependencies any more.

Also you can avoid the `inkscape`dependency by building from a release tarball instead of fetching the code from git, as I mentioned [here](https://github.com/jnsh/arc-theme/issues/178#issuecomment-1076554848). Although, I'm not sure whether that's feasible or smart with nixpkgs :)
