From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: init at 0.12.0
Date: Mon, 11 Jan 2021 18:14:11 +0000
Message-ID: <109036.c758130426@nixpkgs.nixlore.dev>
In-Reply-To: <109036@nixpkgs.nixlore.dev>
References: <109036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109036#issuecomment-758130426
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The blocker is that I don't know how to override the npm electron package to avoid downloading the binary with recent versions of node2nix. I've been able to accomplish this in the past by implementing the override pattern on `nodePackages` but I believe we'd need to use (the recently added) `nodeDependencies` for this package and I don't know if anyone has figured out how to override dependencies of those yet. See https://github.com/svanderburg/node2nix/issues/209.
