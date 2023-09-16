From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_treewide:_sha512_=E2=86=92_hash?=
Date: Sat, 16 Sep 2023 18:07:10 +0000
Message-ID: <255512.c1722284396@nixpkgs.nixlore.dev>
In-Reply-To: <255512@nixpkgs.nixlore.dev>
References: <255512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255512#issuecomment-1722284396
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: Rebased to deal with two minor oopsies in the history:
- one small fix had been squashed in the wrong commit;
- one commit's message was obsolete, as I didn't add SHA-1 support in the end:
  SHA-1 is invalid in SRI hashes, even though `nix` accepts it; see NixOS/nix#8982.
