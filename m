From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.20.2.p2 -> 0.21.1
Date: Sun, 29 Jan 2023 18:59:03 +0000
Message-ID: <213120.c1407743256@nixpkgs.nixlore.dev>
In-Reply-To: <213120@nixpkgs.nixlore.dev>
References: <213120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213120#issuecomment-1407743256
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic.libraw` (musl static) and `pkgsMusl.libraw` (musl dynamic) breaks at `libuv`, which is **possibly** fixed at staging (PR 208275). Would be nice to rebase, to check this.

Update: I have confirmed issue. Rebase to staging is necessary to fix musl/static.
