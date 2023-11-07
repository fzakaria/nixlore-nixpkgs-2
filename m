From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram on Wayland doesnt use system cursor theme.
Date: Tue, 07 Nov 2023 15:40:03 +0000
Message-ID: <181176.c1798930609@nixpkgs.nixlore.dev>
In-Reply-To: <181176@nixpkgs.nixlore.dev>
References: <181176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181176#issuecomment-1798930609
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, for whoever this is still broken, it could simply be a configuration issue. Just for a sanity check, and to cross-check variables, please post the following information:
- Qt theme and platform theme in use
- whether the cursor is broken on eg file dialogs (if not using XDG portals, and especially if using a gtk-based platform theme)
- whether the cursor is broken on another qt6 application such as syncplay
- how you're configuring the cursor theme; if not using home-manager, do take a look at what it does and see whether you're missing something that would possibly fix it (https://github.com/nix-community/home-manager/blob/master/modules/config/home-cursor.nix)
