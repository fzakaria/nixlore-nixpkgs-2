From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmem_max: fix multi module conflict
Date: Mon, 07 Nov 2022 12:50:50 +0000
Message-ID: <199504.c1305569322@nixpkgs.nixlore.dev>
In-Reply-To: <199504@nixpkgs.nixlore.dev>
References: <199504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199504#issuecomment-1305569322
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my understanding is that this is taking the max and not the min.

According to the [code][1] and [doc][2], the final value is the one with the smallest priority. Your current implementation takes the min value as the final value.

[1]: https://github.com/NixOS/nixpkgs/blob/9b1a64618b792d48eaf96acd692b276cecf5872c/lib/modules.nix#L837
[2]: https://nixos.org/manual/nixos/unstable/#sec-option-definitions-setting-priorities
