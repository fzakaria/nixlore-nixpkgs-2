From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer scripts: init check-hydra-by-maintainer.nix
Date: Fri, 27 Nov 2020 10:32:42 +0000
Message-ID: <101741.c734766079@nixpkgs.nixlore.dev>
In-Reply-To: <101741@nixpkgs.nixlore.dev>
References: <101741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101741#issuecomment-734766079
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Tried it on myself, it was a bit slow probably due to hydra rate limiting requests. Looks like the `packagesWith` function is copied from `maintainers/scripts/build.nix`, perhaps eventually we could have some standard library for querying package metadata.

I think hydra got a bit faster lately.
