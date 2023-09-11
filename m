From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Mon, 11 Sep 2023 16:23:52 +0000
Message-ID: <254561.c1714209280@nixpkgs.nixlore.dev>
In-Reply-To: <254561@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#issuecomment-1714209280
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch How would you recommend to handle this kind of dependency resolution? It uses an unpinned version of the tool, which has per-os per-arch distributions.

The only reasonable way I can think of is then to build that package from source as well?

https://github.com/telepresenceio/telepresence/blob/release/v2/build-aux/main.mk#L140-L144
