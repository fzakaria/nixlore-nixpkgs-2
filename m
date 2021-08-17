From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: re-order VK_ICD files
Date: Tue, 17 Aug 2021 01:52:55 +0000
Message-ID: <130984.c899932738@nixpkgs.nixlore.dev>
In-Reply-To: <130984@nixpkgs.nixlore.dev>
References: <130984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130984#issuecomment-899932738
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@compactcode:
```
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git fetch origin pull/130984/head:steam-vulkan-fix-icd
git checkout steam-vulkan-fix-icd
git rebase origin/master
nix-shell -I nixpkgs=. -p steam --run steam
```
