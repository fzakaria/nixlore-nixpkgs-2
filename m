From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalk: init at 5.0
Date: Thu, 12 Oct 2023 12:28:05 +0000
Message-ID: <260590.r1674022320@nixpkgs.nixlore.dev>
In-Reply-To: <260590@nixpkgs.nixlore.dev>
References: <260590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260590#pullrequestreview-1674022320
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is missing an entry like `firewalk = callPackage ../applications/networking/firewalk` in `pkgs/top-level/all-packages.nix` to actually call this package.
