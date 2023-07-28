From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Fri, 28 Jul 2023 19:19:56 +0000
Message-ID: <245931.c1656210075@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656210075
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One strange issue i hit when moving this project from my personal tree to nixpkgs was that the `mvnHash` changed. Further, using `applyPatches` of this PR will also change the `mvnHash` and fail to build. I am not sure if this is expected behaviour of `maven.buildMavenPackage` or if there is something funky i need to patch further in `pom.xml`, as its been a real pain to get it building in a reproducible way.
