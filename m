From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 08:31:03 +0000
Message-ID: <172820.c1125792505@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1125792505
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd personally rather see also the compressed FW as fixed-output derivation. For savings on HDD (even without `nix.autoOptimiseStore = true;`) and on the CDN.

I would rather not do that, because it would not work for arbitrary firmware packages as this does, and because compression is not necessarily reproducible.
