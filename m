From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeatable fetcher tests
Date: Sat, 28 Aug 2021 06:44:33 +0000
Message-ID: <133739.c907582448@nixpkgs.nixlore.dev>
In-Reply-To: <133739@nixpkgs.nixlore.dev>
References: <133739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133739#issuecomment-907582448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we can just put the salt in the `name` parameter. Nix isn't clever enough to find same-hash renames in the store :)
