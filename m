From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udevil: refactor and fix #35650
Date: Wed, 07 Jul 2021 17:23:23 +0000
Message-ID: <128841.c875787789@nixpkgs.nixlore.dev>
In-Reply-To: <128841@nixpkgs.nixlore.dev>
References: <128841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128841#issuecomment-875787789
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you check out the suid bit?

only udevil is set the suid bit in the Makefile.in 
`$(INSTALL_DATA) -o root -g root -m 4755 -D $(INSTALL_SRC)/udevil $(INSTALL_DIR)/udevil`


devmon is run via a systemd system service
