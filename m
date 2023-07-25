From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk_hid init at 0.1.5
Date: Tue, 25 Jul 2023 14:54:17 +0000
Message-ID: <232027.c1649998613@nixpkgs.nixlore.dev>
In-Reply-To: <232027@nixpkgs.nixlore.dev>
References: <232027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232027#issuecomment-1649998613
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at the package now I should probably also add udev rules

udev rules are already supported by `hardware.keyboard.qmk.enable = true`.

> But the package only contains the cli and not the gui since python packaging in nix is meh when you don't have a "actual python package" with like setuptools or pyproject.toml or something.

Oh I should do that. Even though the GUI is more of an afterthought. The python script was just a quick prototype and also serves as a reference for non-rustaceans. 

>  If you want further disscusion this is probably not the right place and we should move to matrix or the fediverse :)
Sure! You can reach me at @johnazoidberg:matrix.org
