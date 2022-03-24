From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unigine-heaven: init at 4.0
Date: Thu, 24 Mar 2022 06:48:34 +0000
Message-ID: <165567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165567
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I want to add a new package. It's Unigine Heaven benchmarking GPU tool.

###### Motivation for this change
I want to add a new package. It's Unigine Heaven benchmarking GPU tool. People will be able to install this benchmarking tool on nixos.

###### Things done
unigine_heaven.nix downloads the program from official site and unpacks it. Then applies autopatchelfhook and creates an executable file in $out/bin to add to environment

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165567
base-commit: 7e0a1f2eec0ec1d16ae4f004c90a14d08647c559
