From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Tue, 13 Apr 2021 07:39:39 +0000
Message-ID: <111951.c818517517@nixpkgs.nixlore.dev>
In-Reply-To: <111951@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#issuecomment-818517517
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose `ExecStopPost` command should be commented out. Someone may want to inspect `nix.cfg` file manually after stopping the service, to see what changes `RCON` does. `ExecStartPre` clears it out anyway.
