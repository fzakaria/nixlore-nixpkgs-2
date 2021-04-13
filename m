From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/quake3-server: Init
Date: Tue, 13 Apr 2021 14:21:43 +0000
Message-ID: <111951.c818776053@nixpkgs.nixlore.dev>
In-Reply-To: <111951@nixpkgs.nixlore.dev>
References: <111951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111951#issuecomment-818776053
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RCON changes are not written to `nix.cfg`. The server creates seperate files for that, if it has permissions to do so. But I think not removing the file might make sense anyway. I'll remove the ExecStpoPost command.
