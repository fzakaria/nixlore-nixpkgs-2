From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: Gnome3 pinentry fails
Date: Fri, 28 May 2021 12:01:11 +0000
Message-ID: <112914.c850368953@nixpkgs.nixlore.dev>
In-Reply-To: <112914@nixpkgs.nixlore.dev>
References: <112914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112914#issuecomment-850368953
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think/hope this issue can be closed now. Our new NixOS VM test now verifies that pinentry works: https://github.com/NixOS/nixpkgs/blob/85662edbfd9829a8182dc9641c2941d44d4a7488/nixos/tests/sway.nix#L86

The comments from Apr 10 should be fixed by #119445 but the original bug report is from Feb 12, i.e. before the update to Sway 1.6 (not sure what happened back then and if it's still an issue).
