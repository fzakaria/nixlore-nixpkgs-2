From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.perlnavigator: init at 0.6.0
Date: Sun, 03 Sep 2023 15:24:58 +0000
Message-ID: <252821.c1704333535@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821#issuecomment-1704333535
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should use separate derivations for the client, server, and browser-ext subdirectories. Then you should be able to link their `node_modules` into the correct place.

This is still unclear to me. For example, if I build the derivation for the server by running `npm run install-server` on the `buildPhase`, I get the same error as pointed above. My doubt is: how can I add `wrappy`?
