From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add the ability to optionally use NSS 3.44
Date: Wed, 29 Jul 2020 08:34:36 +0000
Message-ID: <94101.c665521523@nixpkgs.nixlore.dev>
In-Reply-To: <94101@nixpkgs.nixlore.dev>
References: <94101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94101#issuecomment-665521523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be a problem in nixpkgs, because QtWebEngine 5.15.0 with nss 3.54 doesn't work either, **so it's not our Qt version that's too old**. This version combination is advertised as a dependency [here](http://lfsbookja.osdn.jp/BLFS/svn-sysdja/x/qtwebengine.html) (tho that's not an official Qt page) and used by other distributions such as Arch Linux as well.

Anyways this is kind of urgent because it will probably not be caught by tests so users of the nixos-unstable and nixos-unstable-small channels will receive a broken update.
