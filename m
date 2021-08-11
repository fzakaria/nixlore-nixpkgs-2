From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: Apply patch to avoid segfault.
Date: Wed, 11 Aug 2021 13:42:32 +0000
Message-ID: <133490.c896838373@nixpkgs.nixlore.dev>
In-Reply-To: <133490@nixpkgs.nixlore.dev>
References: <133490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133490#issuecomment-896838373
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool. Would be even better if you could target `staging` and  rebase on 717538e9082a42d97dce9f53740045a73865b18e, which is current `git merge-base` of `master` and `staging`. This way I would be able to build fontforge without building a huge load of other dependencies.
