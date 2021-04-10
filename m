From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg: Gnome3 pinentry fails
Date: Sat, 10 Apr 2021 19:14:50 +0000
Message-ID: <112914.c817189604@nixpkgs.nixlore.dev>
In-Reply-To: <112914@nixpkgs.nixlore.dev>
References: <112914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112914#issuecomment-817189604
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok the issue on my side was that I was using `sway` from `nixpkgs-unstable` (i.e. sway 1.6 now). Going back to 1.5 fixed the problem for me.
