From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ion3: fix src url
Date: Thu, 18 Nov 2021 08:36:27 +0000
Message-ID: <146470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146470
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Found this when reviewing #142834.
http://tuomov.iki.fi/software/dl/ion-3-20090110.tar.gz gave me 404.
I guess it should be https://tuomov.iki.fi/software/ion/dl/ion-3-20090110.tar.gz

###### Things done

- [x] `nix-prefetch ion3 -I nixpkgs=.`
- [x] Confirm that the sha256 is still correct

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146470
base-commit: 60494245ccf867bcfd234fe5497dc89cffb1e56b
