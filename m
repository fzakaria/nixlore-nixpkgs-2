From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeatable fetcher tests
Date: Sat, 14 Aug 2021 21:29:20 +0000
Message-ID: <133739.c898960815@nixpkgs.nixlore.dev>
In-Reply-To: <133739@nixpkgs.nixlore.dev>
References: <133739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133739#issuecomment-898960815
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

Use `nix-store --delete OUTPUT` followed by `nix-build --option substitute false`
