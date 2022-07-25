From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Mon, 25 Jul 2022 16:43:16 +0000
Message-ID: <181347.c1194335684@nixpkgs.nixlore.dev>
In-Reply-To: <181347@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#issuecomment-1194335684
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch PR updated as discussed, PTAL!
Do we need to add some kind of alias for the `aesmd.settings` level? It looks like a breaking change, since original AESMD PR was merged in 22.05 https://github.com/NixOS/nixpkgs/pull/148593

I highly doubt anyone apart from us uses it though, since there's no kernel package with SGX support in nixpkgs anyway AFAIK
