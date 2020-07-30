From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch several Zachtronics games.
Date: Thu, 30 Jul 2020 23:22:30 +0000
Message-ID: <93205.c666770067@nixpkgs.nixlore.dev>
In-Reply-To: <93205@nixpkgs.nixlore.dev>
References: <93205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93205#issuecomment-666770067
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main offender is this line, `export LD_LIBRARY_PATH=$STEAM_LD_LIBRARY_PATH` in `~/.local/share/Steam/steamapps/common/Opus\ Magnum/Lightning`

Removing it allows me to start opus magnum, I'm assuming the other games are similarly packaged
