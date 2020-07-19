From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgtk-menu: init at 1.4.1
Date: Sun, 19 Jul 2020 17:33:20 +0000
Message-ID: <93456.c660680590@nixpkgs.nixlore.dev>
In-Reply-To: <93456@nixpkgs.nixlore.dev>
References: <93456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93456#issuecomment-660680590
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Good point. Swaylock is only used when sgtk-menu detects that it's running on Sway.
> 
> well it does not detect right because I tested on i3.

This is the code responsible for detecting your WM
https://github.com/nwg-piotr/sgtk-menu/blob/b253f8cc6b025635125b4b9e4a6023c20b4b8e35/sgtk_menu/tools.py#L20-L77

> Just a note that there is also an open PR for packaging the C++ version - https://github.com/NixOS/nixpkgs/pull/93189

Judging by the code activity on sgtk-menu, it will eventually be archived.

I will close this PR in favor of #93189.
