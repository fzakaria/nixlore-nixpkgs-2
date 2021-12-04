From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite ships a systemd service unit with an unreplaced ${prefix} variable
Date: Sat, 04 Dec 2021 01:26:47 +0000
Message-ID: <148538.c985940045@nixpkgs.nixlore.dev>
In-Reply-To: <148538@nixpkgs.nixlore.dev>
References: <148538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148538#issuecomment-985940045
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this line was added upstream in 1.9.2 and the version in nixpkgs was upgraded from 1.9.1 to 1.9.4 in October (#142080).
