From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Fri, 07 Jul 2023 15:40:05 +0000
Message-ID: <238101.c1625598465@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1625598465
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things are working for me now:
1. Use `steam -vgui` to open steam with old UI
2. Opt-in to steam beta
3. Disable GPU accelerated rendering in web views
4. Close down steam (and maybe reboot machine?)
5. (Maybe) update your conf files to use latest version of NixOS unstable

I hope this helps people
