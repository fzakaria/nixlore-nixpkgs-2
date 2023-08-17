From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: QGIS
Date: Thu, 17 Aug 2023 20:26:54 +0000
Message-ID: <248239.c1682928072@nixpkgs.nixlore.dev>
In-Reply-To: <248239@nixpkgs.nixlore.dev>
References: <248239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248239#issuecomment-1682928072
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @timlinux ,
sorry for not replying sooner, but I just returned from my vacation and I am just catching up on notifications.
I am very excited to see you interested in Nix.

I was trying to update QGIS in https://github.com/NixOS/nixpkgs/pull/224805 ,but as you saw, I failed there. Yes, it looks like that QGIS can't find `offscreen` for some reason. I'll try to set `QT_QPA_PLATFORM_PLUGIN_PATH` and will see if it helps. 

Do you have any update since your last comment ?

BTW, you are very welcome to join Nix Geospatial Team.
