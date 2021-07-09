From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix cross eval
Date: Fri, 09 Jul 2021 22:00:50 +0000
Message-ID: <129737.c877478241@nixpkgs.nixlore.dev>
In-Reply-To: <129737@nixpkgs.nixlore.dev>
References: <129737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129737#issuecomment-877478241
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, and (cross) build passed.

Command: `nix-build -A pkgsCross.aarch64-multiplatform.spidermonkey_68 --arg config '{ contentAddressedByDefault = true; }'`
