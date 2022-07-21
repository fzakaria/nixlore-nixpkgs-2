From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE chromium based systems cannot attach files after sleep - report empty files everywhere
Date: Thu, 21 Jul 2022 15:13:20 +0000
Message-ID: <164685.c1191608064@nixpkgs.nixlore.dev>
In-Reply-To: <164685@nixpkgs.nixlore.dev>
References: <164685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164685#issuecomment-1191608064
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now was also able to fix the zsh:
I deleted `/home/ssahm/.zcompdump` and similar files and needed to restart the system

This fix took me like literally 2 hours. It would be really great if something like this could not happen
