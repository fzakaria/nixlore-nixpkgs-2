From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts: fontconfig has some fonts registered for which the font files don't exist
Date: Sun, 04 Jun 2023 06:40:40 +0000
Message-ID: <230895.c1575426041@nixpkgs.nixlore.dev>
In-Reply-To: <230895@nixpkgs.nixlore.dev>
References: <230895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230895#issuecomment-1575426041
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reproducing on another machine. And couldn't. `fc-cache -f` seems to have solved an intermittent issue. But I'm wondering whether `fc-cache -f` is necessary or would it have occurred on reboot or at any `home-manager` command?
