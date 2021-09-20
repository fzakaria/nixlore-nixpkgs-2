From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tpm2: define group, fix after #133166
Date: Mon, 20 Sep 2021 06:20:32 +0000
Message-ID: <138600.c922663534@nixpkgs.nixlore.dev>
In-Reply-To: <138600@nixpkgs.nixlore.dev>
References: <138600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138600#issuecomment-922663534
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user id is already dynamically allocated, can you remove the `tss` uid reservation from `ids.nix` too?
