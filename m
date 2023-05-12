From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qtpim: init at unstable-2020-11-02
Date: Fri, 12 May 2023 09:45:12 +0000
Message-ID: <214164.c1545474745@nixpkgs.nixlore.dev>
In-Reply-To: <214164@nixpkgs.nixlore.dev>
References: <214164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214164#issuecomment-1545474745
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I"ll leave the Qt6-reverting variant in the commit history for opinions, but I think I prefer the Qt5-plus-patches variant. This is fetching some patches from Debian, and Debian also does it the Qt5-plus-patches way due to https://invent.kde.org/qt/qt/qtpim/-/tree/kde/5.15 capping out at that commit.
