From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcetrail: fix hash for SourceTrailPythonIndexer
Date: Thu, 24 Dec 2020 17:59:14 +0000
Message-ID: <107533.c750936487@nixpkgs.nixlore.dev>
In-Reply-To: <107533@nixpkgs.nixlore.dev>
References: <107533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107533#issuecomment-750936487
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should've mentioned this, but the example description I've put in the above comment is an accurate one. I've updated the version while creating the previous PR and forgot to update the hash. This slipped through the CI because Nix presumably locates the source by its hash, and the previous download was still remaining in the Nix store.
