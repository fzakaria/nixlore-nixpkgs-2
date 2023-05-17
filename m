From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poco: 1.11.1 -> 1.12.4
Date: Wed, 17 May 2023 23:28:14 +0000
Message-ID: <232340.c1552209836@nixpkgs.nixlore.dev>
In-Reply-To: <232340@nixpkgs.nixlore.dev>
References: <232340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232340#issuecomment-1552209836
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build mumble
@ofborg build pothos

Appear broken by this, nixos x86_64.

FWIW, I don't think we're affected by that security vulnerability because we replace their bundled libraries with our own (via `-DPOCO_UNBUNDLED=ON`). This is one of the main reasons we do that - we will have had those vulnerabilities fixed in our versions of those libraries ages ago. Still, it would be good to get this updated.
