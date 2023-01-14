From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5.qtbase, qt6.qtbase: hardcode QT_QPA_PLATFORM_PLUGIN_PATH too avoid omitting
Date: Sat, 14 Jan 2023 20:25:53 +0000
Message-ID: <210744.c1382908571@nixpkgs.nixlore.dev>
In-Reply-To: <210744@nixpkgs.nixlore.dev>
References: <210744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210744#issuecomment-1382908571
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is normally taken care of by wrapQtAppsHook, I'm not sure why that PR chooses to avoid it.

in qgis the test are executed and fail with this issue from what I see it is a python that load the Qapplication. Does wrapQtAppsHook handle those ?
