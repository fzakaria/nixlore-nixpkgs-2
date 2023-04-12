From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: deprecate symlinkJoin
Date: Wed, 12 Apr 2023 16:48:44 +0000
Message-ID: <225913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225913
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/issues/224291 closed we'll be able to remove hacks like `cudatoolkit_joined = symlinkjoin ...` from most of our packages, except maybe for the ones that use Bazel. We want to get rid of `symlinkJoin`s entirely, since they blow up runtime closure sizes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225913
