From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.nbconvert: use mistune 2.x
Date: Wed, 24 Aug 2022 14:52:01 +0000
Message-ID: <187550.c1225835459@nixpkgs.nixlore.dev>
In-Reply-To: <187550@nixpkgs.nixlore.dev>
References: <187550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187550#issuecomment-1225835459
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since mistune 0.8.4 turned out not to be vulnerable (#188031), I think there's little point backporting this change. May as well keep stable as stable as possible.
