From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Wed, 23 Aug 2023 11:15:03 +0000
Message-ID: <199596.c1689774848@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1689774848
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this a problem affecting all NixOS users or is it just reproducible in the setup of a few people.

For debugging it might help to start `plasmashell` with the env variable `QT_DEBUG_PLUGINS=1` set.
