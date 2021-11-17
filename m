From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a graphical configuration module which is enabled when wayland and or xserver is enabled
Date: Wed, 17 Nov 2021 03:20:11 +0000
Message-ID: <139984.c971138505@nixpkgs.nixlore.dev>
In-Reply-To: <139984@nixpkgs.nixlore.dev>
References: <139984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139984#issuecomment-971138505
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess I agree with you. I just picked up the term from the existing NixOS options `services.xserver.desktopManager.*`. I find these "desktop manager" / "desktop environment" / "window manager" / "compositor" terminologies unhelpful when we are really talking about whatever program is launched by a session file. That's why I'd rather call the option `sessions` or similar.
