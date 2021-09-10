From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.glfw: init at 2.2.0
Date: Fri, 10 Sep 2021 12:20:02 +0000
Message-ID: <137256.c916862784@nixpkgs.nixlore.dev>
In-Reply-To: <137256@nixpkgs.nixlore.dev>
References: <137256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137256#issuecomment-916862784
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137256` at 9a5b0f5f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.glfw
- python39Packages.glfw

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/glfw/default.nix:14:15:
```
   |
14 |   patches = [ ./search-path.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 137256` at 3e10c97c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.glfw
- python39Packages.glfw
