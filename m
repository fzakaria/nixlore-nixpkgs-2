From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 14:45:24 +0000
Message-ID: <249165.r1607106808@nixpkgs.nixlore.dev>
In-Reply-To: <249165@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#pullrequestreview-1607106808
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I would love to get this merged soon. Nix caused the regression but the merged fix from today wouldn't even fix this issue (because it only checks for trailing `/`): https://github.com/NixOS/nix/pull/8869

And I'd rather not wait around for Nix to unbreak this regression if we can fix it more quickly in Nixpkgs.

Reviewed-by: solson <solson@users.noreply.github.com>
