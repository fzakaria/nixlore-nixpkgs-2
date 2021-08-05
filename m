From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Replace package without rebuilding world
Date: Thu, 05 Aug 2021 08:21:31 +0000
Message-ID: <132749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132749
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that replaceDependency allows for replacing the dependency of a single package without rebuilding the package itself: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/replace-dependency.nix

Let's say I want to apply a patch to the Python interpreter - but I don't want packages depending on Python to be rebuilt. Of course I could use replace-dependency on every single one of these Python-packages to replace Python. But is there a way of applying such a change globally?

The idea is to get a quick developer feedback loop for testing out changes without waiting for the world to rebuild after every change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132749
