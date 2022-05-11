From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyopenssl: mark broken on aarch64-darwin
Date: Wed, 11 May 2022 04:40:04 +0000
Message-ID: <172397.c1123179295@nixpkgs.nixlore.dev>
In-Reply-To: <172397@nixpkgs.nixlore.dev>
References: <172397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172397#issuecomment-1123179295
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good solution. You don't have to use callbacks in pyopenssl.

Marking pyopenssl as broken locks out a ton of packages on aarch64-darwin that were working perfectly fine. 1703 were removed in the latest evaluation:

* https://hydra.nixos.org/eval/1761158#tabs-removed
