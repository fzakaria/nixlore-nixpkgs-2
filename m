From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_treewide:_sha512_=E2=86=92_hash?=
Date: Sat, 16 Sep 2023 18:07:59 +0000
Message-ID: <255512.rc1327992776@nixpkgs.nixlore.dev>
In-Reply-To: <255512@nixpkgs.nixlore.dev>
References: <255512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255512#discussion_r1327992776
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix

These are in sha512 for the reason that the upstream provides these hashes in a signed file. Our updater verifies the gpg signature on the files, so we really want to keep them like this for the time being.
