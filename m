From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runit: Add Darwin Compatibility
Date: Tue, 02 Jun 2020 23:53:45 +0000
Message-ID: <89330.c637871650@nixpkgs.nixlore.dev>
In-Reply-To: <89330@nixpkgs.nixlore.dev>
References: <89330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89330#issuecomment-637871650
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW prior to Nix 2.3.5 I just had my `nix.conf` declare `extra-sandbox-paths` with pretty much the exact set of paths that Nix 2.3.5 now includes. Building in the macOS sandbox wasn't usable otherwise.
