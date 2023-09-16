From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_treewide:_sha512_=E2=86=92_hash?=
Date: Sat, 16 Sep 2023 18:10:52 +0000
Message-ID: <255512.rc1327993086@nixpkgs.nixlore.dev>
In-Reply-To: <255512.rc1327992776@nixpkgs.nixlore.dev>
References: <255512@nixpkgs.nixlore.dev> <255512.rc1327992776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255512#discussion_r1327993086
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix

Those are still the same hashes, just in SRI encoding rather than hex, but if it makes things easier for you I'll gladly revert the change on that file.
