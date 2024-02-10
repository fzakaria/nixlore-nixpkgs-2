From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Sat, 10 Feb 2024 08:58:31 +0000
Message-ID: <248972.c1936943729@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1936943729
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is supposed to auto-login for existing users that puts one into Admin mode right away. (Tested working) There is a default password and changing it is optional.

On first reboot after update, it prompted me to authenticate with a password. Not knowing which password it was asking for, I tried 3 different ones. I assume that failed to authenticate, and the user menu in the top right said I was a guest afterwards.

I think I just relaunched the app, and that time it didn't prompt for a password and just logged me in as admin. Not knowing what suddenly made it not prompt for an unknown password, I quickly set a new one.
