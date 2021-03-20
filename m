From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.graphite-web: update dependencies
Date: Sat, 20 Mar 2021 19:54:35 +0000
Message-ID: <117056.c803454795@nixpkgs.nixlore.dev>
In-Reply-To: <117056@nixpkgs.nixlore.dev>
References: <117056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117056#issuecomment-803454795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117056` at cc754317 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.graphite-web <https://gist.github.com/30d9a6dccddbe61625b72be137947f1b>
- python39Packages.graphite-web <https://gist.github.com/9522b18cca3af9c0d9fe2a3a62fdb41d>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/graphite-web/default.nix:27:5:
```
   |
27 |     ./update-django-tagging.patch
   |     ^
```
