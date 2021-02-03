From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package auctex fails to be fetched
Date: Wed, 03 Feb 2021 14:15:22 +0000
Message-ID: <110796.c772541583@nixpkgs.nixlore.dev>
In-Reply-To: <110796@nixpkgs.nixlore.dev>
References: <110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110796#issuecomment-772541583
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They compress older versions for some reason. In principle, Nix could try to fetch both `X` and `X.lz` and use the first successful result.
