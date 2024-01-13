From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `protontricks` refuses to open xorg windows: `nodrv_CreateWindow`
Date: Sat, 13 Jan 2024 18:29:05 +0000
Message-ID: <251056.c1890671461@nixpkgs.nixlore.dev>
In-Reply-To: <251056@nixpkgs.nixlore.dev>
References: <251056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251056#issuecomment-1890671461
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing a very similar issue with NVIDIA + protontricks (in optimus sync and offload modes). It seems to be unable to find `$XAUTHORITY` (`Authorization required, but no authorization protocol specified` seems to be a common error in broken xrdp and WSL setups where `$XAUTHORITY` is broken)
