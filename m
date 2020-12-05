From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [KDE] KIO/KApplicationTrader never seems to remember default?
Date: Sat, 05 Dec 2020 03:15:43 +0000
Message-ID: <104932.c739114789@nixpkgs.nixlore.dev>
In-Reply-To: <104932@nixpkgs.nixlore.dev>
References: <104932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104932#issuecomment-739114789
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are inclined to debug this further, you should check if that MIME type `text/.rpy` actually is defined on your system. (It's not defined on mine, for example.) There would be an entry in `/run/current-system/sw/share/mime` for it.
