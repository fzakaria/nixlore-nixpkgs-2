From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Sat, 02 Jan 2021 03:24:53 +0000
Message-ID: <108010.c753424694@nixpkgs.nixlore.dev>
In-Reply-To: <108010@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#issuecomment-753424694
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Thanks.

We are not even aware `hnix-store-core` is in Stackage Nightly, and I have no idea why it needs to be there, Store* has no reverse-deps except us, and it is stupid to publish the Nix parser/interpreter to Stackage, especially in this still rough state. And you probably know how it is when people try to prematurely sneak the projects you develop into the Stackage, project flops in and out of Stackage and you take the heat from that rapid oscillation.
