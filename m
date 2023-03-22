From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_git.llvm: run the tests on macOS
Date: Wed, 22 Mar 2023 18:46:16 +0000
Message-ID: <222220.c1480086587@nixpkgs.nixlore.dev>
In-Reply-To: <222220@nixpkgs.nixlore.dev>
References: <222220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222220#issuecomment-1480086587
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested locally (ofborg timed out) yet but I expect we'll also need parts of eafb8fbd3215f0fe6b1d4a0360a9c4f761677179 to get the tests to pass on `x86_64-darwin`.

---

Has anyone looked into the [`aarch64-linux` failure](https://logs.nix.ci/?key=nixos/nixpkgs.222220&attempt_id=74c86bde-9bac-46ee-9d82-04ed77788ee6) already?
