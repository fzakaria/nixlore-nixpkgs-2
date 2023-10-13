From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewalk: init at 5.0
Date: Fri, 13 Oct 2023 06:36:57 +0000
Message-ID: <260590.r1675807804@nixpkgs.nixlore.dev>
In-Reply-To: <260590@nixpkgs.nixlore.dev>
References: <260590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260590#pullrequestreview-1675807804
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You still should move your package to the [by-name hierarchy](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#readme) or, if you want to stick to the current category-based hierarchy, add this package to `pkgs/top-level/all-packages.nix` as detailed above.
