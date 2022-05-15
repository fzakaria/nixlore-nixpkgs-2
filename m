From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sun, 15 May 2022 19:31:10 +0000
Message-ID: <173006.c1127006319@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#issuecomment-1127006319
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lib.getExe` was added

I think we've considered `exec`, but it has a very specific meaning in POSIX that doesn't apply, and there's also some ambiguity with `nix-exec`.
