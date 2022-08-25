From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removeReferencesTo: kill lone hashes
Date: Thu, 25 Aug 2022 22:44:52 +0000
Message-ID: <188299.c1227829672@nixpkgs.nixlore.dev>
In-Reply-To: <188299@nixpkgs.nixlore.dev>
References: <188299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188299#issuecomment-1227829672
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell it only looks for the hash: https://github.com/NixOS/nix/blob/master/src/libstore/references.cc

Indeed in the compressed file I was looking at, the hash was completely isolated and Nix still complained if it was in `disallowedReferences`.
