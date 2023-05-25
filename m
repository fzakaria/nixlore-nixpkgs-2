From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: alias vendorSha256 to vendorHash
Date: Thu, 25 May 2023 22:12:37 +0000
Message-ID: <225371.c1563569967@nixpkgs.nixlore.dev>
In-Reply-To: <225371@nixpkgs.nixlore.dev>
References: <225371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225371#issuecomment-1563569967
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee I'd like to merge this first as it'll make the subsequent PRs simpler if we don't need to handle _unset and only need vendorSha256 in a couple of places.
