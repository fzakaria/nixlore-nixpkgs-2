From: "jkarni" <jkarni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: use upstream commit that is compatible with Nix 2.13
Date: Fri, 28 Apr 2023 08:41:28 +0000
Message-ID: <228541.c1527198833@nixpkgs.nixlore.dev>
In-Reply-To: <228541@nixpkgs.nixlore.dev>
References: <228541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228541#issuecomment-1527198833
X-GitHub-Login: jkarni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change means `nix-serve-ng` *won't* work with nix < 2.13 (see [here](https://github.com/aristanetworks/nix-serve-ng/pull/25)). But since presumably people will be using nix > 2.13, LGTM.
