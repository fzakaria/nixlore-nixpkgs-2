From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve security about acme certs
Date: Tue, 28 Jun 2022 13:29:19 +0000
Message-ID: <179155.r1021741231@nixpkgs.nixlore.dev>
In-Reply-To: <179155@nixpkgs.nixlore.dev>
References: <179155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179155#pullrequestreview-1021741231
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good now! Thanks for adding that change.


> I don't think this will cause any break since we have `mkCertOwnershipAssertion`. With `mkCertOwnershipAssertion`, `SupplementaryGroups` is redundant currently.

Ah I didn't see this, then yeah it should be safe enough.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
