From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: syncthing-tray isn't dependent on syncthing
Date: Wed, 09 Feb 2022 07:11:05 +0000
Message-ID: <155481.c1033419612@nixpkgs.nixlore.dev>
In-Reply-To: <155481@nixpkgs.nixlore.dev>
References: <155481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155481#issuecomment-1033419612
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It successfully starts syncthing on http://127.0.0.1:8384/ , but syncthingtray still doesn't show anything.

Like this?

![Screenshot](https://user-images.githubusercontent.com/56984513/153138244-68f47fb0-fe88-4456-8922-e84b7de22945.png)

click anything in right-click menu also cannot work normally, and log says something like

> plasmashell[1336]: file:///nix/store/zb7xamnw6bmfw44wfck5fvcilvdw8pas-syncthingtray-1.1.3/share/plasma/plasmoids/martchus.syncthingplasmoid/contents/ui/main.qml:53: TypeError: Property 'showLog' of object QObject(0x4297830) is not a function

The DE I use is kde plasma
and NixOS version is 22.05.20220207.60c52a7

It seems that this is related to Qt or plasma?
Maybe something is missing?
