From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 12:24:43 +0000
Message-ID: <161221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…ne_heaven 4.0 | init at 4.0 | refactor installing package | etc)

I want to add a new package. It's Unigine Heaven benchmarking GPU tool.


###### Motivation for this change
I want to add a new package. It's Unigine Heaven benchmarking GPU tool. People will be able to install this benchmarking tool on nixos.

###### Things done
unigine_heaven.nix downloads the program from official site and unpacks it. Then applies autopatchelfhook and creates symlink of the execution file in $out/bin to add to environment.

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161221
base-commit: 7e0a1f2eec0ec1d16ae4f004c90a14d08647c559
