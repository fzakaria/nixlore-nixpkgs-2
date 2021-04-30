From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Fri, 30 Apr 2021 08:10:00 +0000
Message-ID: <106465.c829923509@nixpkgs.nixlore.dev>
In-Reply-To: <106465@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#issuecomment-829923509
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 Yes I can test the build and connection to one of my vpn's on my Mac machine. Unfortunately `darwin.network_cmds` currently breaks the build https://github.com/NixOS/nixpkgs/issues/118195. This is not a simple typo as suggested in the issue comments but in order to fix it you'll need some deeper knowledge about `appleDerivation` and the whole refactoring/apple sdk upgrade that is currently going on.

@SuperSandro2000 Do you know more about this issue? Who can help us here?
