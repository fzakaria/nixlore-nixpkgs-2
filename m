From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diswall: init at 0.2.0
Date: Sat, 20 Aug 2022 18:09:53 +0000
Message-ID: <187596.c1221378867@nixpkgs.nixlore.dev>
In-Reply-To: <187596@nixpkgs.nixlore.dev>
References: <187596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187596#issuecomment-1221378867
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK `diswall` uses `ipset` which is not compatible with `nftables` backend used in NixOS. There is an [issue](https://github.com/dis-works/diswall-rs/issues/2) about `nftables` support though.
