From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 11.0.6 -> 11.0.7
Date: Wed, 09 Mar 2022 19:53:51 +0000
Message-ID: <163430.r904903402@nixpkgs.nixlore.dev>
In-Reply-To: <163430@nixpkgs.nixlore.dev>
References: <163430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163430#pullrequestreview-904903402
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM on x86_64

As far as i686 is concerned it's this pre-existing `graphene-hardened-malloc` thing right? I built `legacyPackages.i686-linux.tor-browser-bundle-bin.src` and it's good to go. That meets my requirements.

Reviewed-by: bbjubjub2494 <bbjubjub2494@users.noreply.github.com>
