From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Wed, 06 Jan 2021 14:04:27 +0000
Message-ID: <107495.c755316661@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-755316661
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've found that I need to force `QT_QPA_PLATFORM=xcb` for zoom to run at all now.

@lovesegfault is it possible that you have (by default) `QT_QPA_PLATFORM` set to `wayland`? I don't experience this issue with the version of zoom-us that's currently in nixpkgs.
