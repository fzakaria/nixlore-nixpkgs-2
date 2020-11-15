From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Sun, 15 Nov 2020 15:30:46 +0000
Message-ID: <103909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/97430

###### Things done

reviewed the source and read up on the rpc; added the patch; built and executed on nixos 20.09; tried out adding, removing and moving torrents to verify nothing gets accidentally deleted...

I'm still not too happy about what essentially comes down to circumventing rpc changes between versions instead of properly updating the sources to the new specs but I haven't noticed anything that can lead to data loss and upstream hasn't reviewed much other than translations for months AND this project has a long history of going out of maintenance and forking...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103909
base-commit: 750a5146f9ab213288d59edef3d8ea156a583bcf
