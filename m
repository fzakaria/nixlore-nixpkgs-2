From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: mostly noop: refer to `src.name` or similar in `sourceRoot` where appropriate
Date: Tue, 01 Aug 2023 15:14:01 +0000
Message-ID: <245388.c1660530392@nixpkgs.nixlore.dev>
In-Reply-To: <245388@nixpkgs.nixlore.dev>
References: <245388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245388#issuecomment-1660530392
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my 2 cents on this but...

I just checked the changes and many `rec` are added where `finalAttrs` pattern could be used (_only with stdenv.mkDerivation_). Don't you think it would be better to use directly `finalAttrs` instead?

This is something that (_as a very new Nixpkgs committer/reviewer_) I always try to enforce in PRs from new contributors... how about doing it here as well?
