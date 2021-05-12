From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Wed, 12 May 2021 17:52:35 +0000
Message-ID: <107728.c839978474@nixpkgs.nixlore.dev>
In-Reply-To: <107728@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#issuecomment-839978474
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building the following derivation manually under different swap options:
`nix-build -A config.system.build.etc`

Don't know if this suffices
