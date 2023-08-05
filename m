From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: ensure shell completion has more than 256 bytes
Date: Sat, 05 Aug 2023 21:02:09 +0000
Message-ID: <247099.r1564015364@nixpkgs.nixlore.dev>
In-Reply-To: <247099@nixpkgs.nixlore.dev>
References: <247099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247099#pullrequestreview-1564015364
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you should rename that terraform commit to a treewide one and move the package fixes to that commit. 

nixpkgs-review is doing nix log with all the failed derivations and it will take some time
