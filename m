From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extend nix-prefetch-git to support passing tree hashes as "rev"
Date: Sun, 14 Mar 2021 12:25:18 +0000
Message-ID: <104714.c798898213@nixpkgs.nixlore.dev>
In-Reply-To: <104714@nixpkgs.nixlore.dev>
References: <104714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104714#issuecomment-798898213
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: This caused a regression that isn't the fault of this PR but it now becomes apparent that `checkout_hash()` is also relevant for some Git tags (which obviously fails now): #116307

(Just to link that issue here in case anyone else runs into that and finds this PR.)
