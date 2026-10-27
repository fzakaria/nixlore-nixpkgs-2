From: "Cu3PO42" <Cu3PO42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Tue, 27 Oct 2026 23:51:41 +0000
Message-ID: <255890.c6456514220@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-6456514220
X-GitHub-Login: Cu3PO42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Bun 1.4.4 recently added `bun pm fetch` which makes this much easier, I decided to take a stab at building a `buildBunPackage` that tries to be as close to `buildNpmPackage` as reasonably possible. It needs neither generated Nix files nor IFD. For now it's available in a separate [repo](https://github.com/Cu3PO42/build-bun-package).

I've tested it on a few packages and it seems to be working as expected, however I wouldn't yet call this done.
