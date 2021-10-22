From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bison: 3.7.6 -> 3.8.2
Date: Fri, 22 Oct 2021 19:05:26 +0000
Message-ID: <141210.c949893611@nixpkgs.nixlore.dev>
In-Reply-To: <141210@nixpkgs.nixlore.dev>
References: <141210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141210#issuecomment-949893611
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative to splitting `3.5` into a separate `.nix` file we can also get rid of it if we fix it's two users (both are trivial):
- age: https://github.com/NixOS/nixpkgs/pull/142451
- ruby: https://github.com/NixOS/nixpkgs/pull/142598

Let's see what gets merged first.
