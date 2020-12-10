From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi-pdfreader 2.01
Date: Thu, 10 Dec 2020 01:58:27 +0000
Message-ID: <96647.c742183071@nixpkgs.nixlore.dev>
In-Reply-To: <96647@nixpkgs.nixlore.dev>
References: <96647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96647#issuecomment-742183071
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I do it like that but doesn't help, I tried to updated to kodi 20.09 just now didn't change anything. I think part of the problem is that kodi version of pdfreader is 1.02 instead of the current version 2.01 (or whatever is currently the latest), so 1.02 does not work with other reasons and when I install "manual" over zip file the 2.01 your python.pillow dependency get's not correctly installed for that package.

Even in unstable is still 1.02 while 2.01 is current:
https://github.com/i96751414/plugin.image.pdfreader/releases
