From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: build system using local nix store first
Date: Wed, 30 Jun 2021 12:59:26 +0000
Message-ID: <128698.c871382372@nixpkgs.nixlore.dev>
In-Reply-To: <128698@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698#issuecomment-871382372
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a better workaround is to do some overlayfs trickery to overlay `/mnt/nix` over `/nix`. Something like this: https://github.com/balsoft/nixos-config/blob/ea72d681ef5f8fe40f97ee8e8e1714bae34ed46d/bootstrap (it's quite terrible but I think the idea is valid)

(Oh, no, my thing doesn't use overlayfs; I don't remember where I saw the overlayfs then.)
