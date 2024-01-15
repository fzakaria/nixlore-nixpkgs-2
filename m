From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `protontricks` refuses to open xorg windows: `nodrv_CreateWindow`
Date: Mon, 15 Jan 2024 15:51:40 +0000
Message-ID: <251056.c1892418950@nixpkgs.nixlore.dev>
In-Reply-To: <251056@nixpkgs.nixlore.dev>
References: <251056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251056#issuecomment-1892418950
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be related to bwrap and the environment getting lost somewhere, `--no-bwrap` sort of fixes the issue, except if you try to run something in a wineprefix that already has a wineserver running, the processes wouldn't be aware of each other.
