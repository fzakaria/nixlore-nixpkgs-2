From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 07 May 2021 11:30:14 +0000
Message-ID: <104712.c834288993@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#issuecomment-834288993
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently, `makeScope` is used (probably to make extending the package set easier), but extending the package set of wordlists is still not easy, because it involves `overrideAttrs` on `withLists` to be comfortably usable. Additionally, I'm unsure if we should provide an attribute `withLists'` which takes the list of packages directly instead of a function.
