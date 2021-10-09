From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-9.2.x.nix: overrides
Date: Sat, 09 Oct 2021 12:40:45 +0000
Message-ID: <141095.c939290879@nixpkgs.nixlore.dev>
In-Reply-To: <141095@nixpkgs.nixlore.dev>
References: <141095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141095#issuecomment-939290879
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm having trouble building `integer-logarithms` because it's not finding `ghc-bignum` as a dependency. I see that it's set to `null` in `configuration-ghc-9.2.x.nix`, however it is also set to null in `configuration-ghc-9.0.x.nix` and that seems to work just fine. Any pointers?
