From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjfx11: fix build
Date: Fri, 03 Mar 2023 19:02:53 +0000
Message-ID: <219392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219392
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openjfx11: fix build

> Configure project :
> Package gtk+-2.0 was not found in the pkg-config search path.
> Perhaps you should add the directory containing `gtk+-2.0.pc'
> to the PKG_CONFIG_PATH environment variable
> No package 'gtk+-2.0' found

Error logs: https://termbin.com/1xhep

Adding gtk2 fixed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219392
base-commit: e4a9caf894df46662d237d8de5d146d8c11ac4e9
