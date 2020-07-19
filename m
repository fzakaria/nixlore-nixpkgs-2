From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgtk-menu: init at 1.4.1
Date: Sun, 19 Jul 2020 17:10:31 +0000
Message-ID: <93456.c660677657@nixpkgs.nixlore.dev>
In-Reply-To: <93456@nixpkgs.nixlore.dev>
References: <93456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93456#issuecomment-660677657
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When clicking on the `lock` button, it seems that it depends on swaylock. I wonder if the path should be hardcoded.

Good point. Swaylock is only used when sgtk-menu detects that it's running on Sway.

I don't know whether `substituteAll` is more appropriate than setting the path in the wrapper.
