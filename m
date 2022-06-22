From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.thelounge fails to build
Date: Wed, 22 Jun 2022 04:18:55 +0000
Message-ID: <178528.c1162620279@nixpkgs.nixlore.dev>
In-Reply-To: <178528@nixpkgs.nixlore.dev>
References: <178528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178528#issuecomment-1162620279
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is super weird -- the revision of the sqlite3 repo didn't change, yet the hash that node2nix generated was completely different. The fact that this fixed itself after running it again just adds to it. Guess we can just hope it doesn't happen again (to this or any other packages), else we have a much worse issue in our hands.

@SuperSandro2000 Since this was your run of node2nix, do you have any clue what could've happened here?
