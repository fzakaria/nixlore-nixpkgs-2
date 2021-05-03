From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bubblemail update to 1.4 and adding avatar support [includes proposed nix changes]
Date: Mon, 03 May 2021 19:57:48 +0000
Message-ID: <121616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121616
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current bubblemail entry:
  pkgs/applications/networking/mailreaders/bubblemail/default.nix
is still at version 1.3 and and does not contain support for avatars.  This requires using the vala compiler and fixing some of the builtin paths.   I got everything working for me with the following nix derivation replacement:

[](url)https://gist.github.com/barryfm/b50dc60bdfad48fca5ca75736dc3126b

Although this is usually done through a pull request, it seem like overkill for a simple update, which will probably be updated before applying.

Comments by the maintainer @doronbehar requested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121616
