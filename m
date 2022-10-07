From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Fri, 07 Oct 2022 00:31:28 +0000
Message-ID: <194345.c1270892609@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1270892609
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But is it useful to Nixpkgs? 

I would say definitely! A Nix binary cache is a perfectly valid kind of software that I might want to build. It is an end goal in itself, if you're trying to work with Nix substituters.

For a close analogy of something already in Nixpkgs, consider `dockerTools`. Nixpkgs only actually uses it in a few places, but exports it because it is useful for people to be able to build Docker containers--they too are a useful software end product.

Since Nix binary caches are a native part of the Nix ecosystem, Nixpkgs seems like a very natural place to add support.
