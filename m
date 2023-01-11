From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budgie.budgie-screensaver: init at 5.1.0
Date: Wed, 11 Jan 2023 11:43:18 +0000
Message-ID: <209984.c1378625384@nixpkgs.nixlore.dev>
In-Reply-To: <209984@nixpkgs.nixlore.dev>
References: <209984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209984#issuecomment-1378625384
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested automatic screen lock, locking from panel, locking with `budgie-screensaver-command -l`. Also tested with GDM, seems to work. 

Looks like we are lucky that since it is [not possible](https://github.com/NixOS/nixpkgs/issues/64611) to install GNOME and Budgie together [right now](https://github.com/FedericoSchonborn/budgie-nix/blob/3737f7cece6a68d372ef9525415511b1e147938c/modules/services/x11/desktop-managers/budgie.nix#L153), we don't need to investigate why those hardcoded absolute [path](https://github.com/BuddiesOfBudgie/budgie-screensaver/blob/e54d7e7be8d338c98927cf5d7fd52ec4edccfca4/src/gnome-screensaver.c#L47) are there :see_no_evil:
