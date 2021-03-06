From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzip: 0.640 -> 0.641
Date: Sat, 06 Mar 2021 04:28:21 +0000
Message-ID: <115224.c791870541@nixpkgs.nixlore.dev>
In-Reply-To: <115224@nixpkgs.nixlore.dev>
References: <115224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115224#issuecomment-791870541
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to add yourself to the list of `meta.maintainers` for this package, e.g.
```nix
  meta = {
   # ...
   maintainers = with lib.maintainers; [ ajs124 ];
   # ...
  };
```
as this seems to be the second time you version-bumped this package.
