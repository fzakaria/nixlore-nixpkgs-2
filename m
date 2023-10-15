From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Update for GNOME 45
Date: Sun, 15 Oct 2023 11:28:53 +0000
Message-ID: <260458.c1763360498@nixpkgs.nixlore.dev>
In-Reply-To: <260458@nixpkgs.nixlore.dev>
References: <260458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260458#issuecomment-1763360498
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert in #261196. I just noticed that after the update some extensions fail to build, which is a bit weird because I really thought we had CI to do some basic building of changed packages. So @jtojnar please don't re-add the commit to the gnome branch yet, as it requires more work. Also I'm currently writing a test suite to make sure this hopefully doesn't ever happen again.
