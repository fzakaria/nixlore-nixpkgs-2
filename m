From: "sheldonneuberger-sc" <sheldonneuberger-sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunnel: fix 5.65 compile on darwin
Date: Sat, 03 Sep 2022 23:25:50 +0000
Message-ID: <188561.c1236212748@nixpkgs.nixlore.dev>
In-Reply-To: <188561@nixpkgs.nixlore.dev>
References: <188561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188561#issuecomment-1236212748
X-GitHub-Login: sheldonneuberger-sc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about fetchpatch, that's nice. Updated commit to use that, and removed the hardcoded patch file. Also did a nix-build to confirm build still works.
