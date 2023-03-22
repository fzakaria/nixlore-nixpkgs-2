From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Wed, 22 Mar 2023 08:11:09 +0000
Message-ID: <161369.c1479078601@nixpkgs.nixlore.dev>
In-Reply-To: <161369@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#issuecomment-1479078601
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I work around the above issue with the LBYL strategy by checking whether there's an attribute named `sha256` in the manifest (`package.json`).

The hash query implementation is here:
https://github.com/ShamrockLee/nixpkgs/compare/prefetch-vscode-ext...ShamrockLee:nixpkgs:prefetch-vscode-ext-query

It can be included in the future when https://github.com/eclipse/openvsx/pull/678 is merged.
