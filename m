From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Wed, 02 Oct 2024 14:41:13 +0000
Message-ID: <256956.c2388829709@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-2388829709
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this on macos:

> <unknown>:0: error: IR generation failure: Cannot read legacy layout file at '/private/tmp/nix-build-swift-5.8.drv-0/build/swift/bootstrapping0/lib/swift/macosx/layouts-x86_64.yaml'
       > ninja: build stopped: subcommand failed.
     >  For full logs, run 'nix log /nix/store/p15i9vfiwh94nivlbm9046wyqafv8sjz-swift-5.8.drv'.>
