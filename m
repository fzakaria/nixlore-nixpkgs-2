From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Mon, 15 Nov 2021 19:28:52 +0000
Message-ID: <146011.c969245101@nixpkgs.nixlore.dev>
In-Reply-To: <146011@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#issuecomment-969245101
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work! My comments:
- I do not get why https://github.com/NixOS/nixpkgs/pull/146011/commits/a1dfbf6bec8272196a27717f091a0f60d9f6866c belongs into this PR.
- At my first try I get `jq: error (at /nix/store/s9…nj-nncp.json:14): null (null) and object ({"self":{"e...) cannot be multiplied` when merging my config in build, but the rebuild succeeds, with an empty `/etc/nncp.hjson` ­– maybe this should be handled more cleanly, or documented what to do and what not to do.
- nixos test succeeds :+1:
