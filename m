From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meilisearch: 0.9.0 -> 0.21.1
Date: Thu, 02 Sep 2021 19:28:52 +0000
Message-ID: <136353.c911990843@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353#issuecomment-911990843
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada: Heyo! Thanks for the nice words!

I think that the iconv issue is probably something very general, e.g. every build step would need this dependency and `buildRustCrate` should be changed accordingly.

With the naming issue: A quick workaround would be to wrap the derivation. I don't think that the underlying `buildRustCrate` supports renaming but I don't remember without digging into the code.
