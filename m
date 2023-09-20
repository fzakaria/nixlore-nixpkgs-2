From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Wed, 20 Sep 2023 07:20:55 +0000
Message-ID: <221156.c1727114688@nixpkgs.nixlore.dev>
In-Reply-To: <221156@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#issuecomment-1727114688
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build geph.cli geph.gui

FYI in the future you can use `geph.{cli,gui}: ...` in the commit title to make ofborg build the non-nonfree one automatically.
https://github.com/NixOS/ofborg#automatic-building

ofborg just got support for brace expansion so i gotta advertise it :)
