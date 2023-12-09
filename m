From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/top-level: improve replaceRuntimeDependencies
Date: Sat, 09 Dec 2023 20:13:38 +0000
Message-ID: <257234.c1848668694@nixpkgs.nixlore.dev>
In-Reply-To: <257234@nixpkgs.nixlore.dev>
References: <257234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257234#issuecomment-1848668694
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't *really* review now, but tests will be needed, and, more superficially, use `let inherit (lib)` or if necessary `let inherit (builtins)` to make the code a little more readable, and a bit faster (don't know if this has hot paths, but it's the second argument for it ;) ).
