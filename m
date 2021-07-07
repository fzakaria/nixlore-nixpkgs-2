From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 300x regression in binutils `strip` performance
Date: Wed, 07 Jul 2021 14:48:10 +0000
Message-ID: <129467.c875668392@nixpkgs.nixlore.dev>
In-Reply-To: <129467@nixpkgs.nixlore.dev>
References: <129467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129467#issuecomment-875668392
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`binutils` 2.37 [will include the fix for this](https://sourceware.org/bugzilla/show_bug.cgi?id=28058#c3).

We may want to backport the patch, either into nixpkgs in general, or to override the `strip` that ghc and `haskellPackages` use specifically, to reduce Hydra building time and user frustration on NixOS 21.05 (cc @maralorn @sternenseemann).
