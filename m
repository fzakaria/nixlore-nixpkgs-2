From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: init at 0.15.0
Date: Tue, 25 Oct 2022 17:04:42 +0000
Message-ID: <190834.c1290874711@nixpkgs.nixlore.dev>
In-Reply-To: <190834@nixpkgs.nixlore.dev>
References: <190834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190834#issuecomment-1290874711
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GUI doesn't work (simply typing `ludusavi` should open the GUI).
[I made a branch that fixes the issue](https://github.com/SuperSamus/nixpkgs/blob/ludusavi/pkgs/applications/backup/ludusavi/default.nix).
Not sure if some of the stuff should be _only_ in either `buldInputs` or `libPath` (instead of both).
~File picker doesn't work (not the biggest deal), don't know if it's related to https://github.com/Seeker14491/opener/issues/4.~
