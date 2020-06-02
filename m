From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runit: Add Darwin Compatibility
Date: Tue, 02 Jun 2020 23:53:00 +0000
Message-ID: <89330.c637870933@nixpkgs.nixlore.dev>
In-Reply-To: <89330@nixpkgs.nixlore.dev>
References: <89330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89330#issuecomment-637870933
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3.5 [added `/System/Library/Frameworks` to the default sandbox paths on macOS](https://github.com/NixOS/nix/blob/2.3.5/src/libstore/globals.cc#L66) so it should work there. This basically obsoletes #67166 though at the cost of allowing access to frameworks that aren't included anywhere in the dependency list.
