From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python3Packages.openxla
Date: Sun, 02 Apr 2023 11:36:02 +0000
Message-ID: <224354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224354
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Long-term, I think we should vendor https://github.com/openxla/xla/ and trick tensorflow's and jax's bazel builds into using our packaged version of it, instead of relying on the impure bazel fetch

The effort would probably be greatly simplified by https://github.com/openxla/xla/issues/1

CC Tensorflow maintainers: @abbradar @jyp 
CC JAX maintainers: @samuela 

**Metadata**

* homepage URL: https://github.com/openxla/xla
* source URL: https://github.com/openxla/xla
* license: asl20
* platforms: unix, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224354
