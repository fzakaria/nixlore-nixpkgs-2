From: "dtb11288" <dtb11288@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: surfshark-vpn-gui
Date: Sun, 25 Jun 2023 17:20:11 +0000
Message-ID: <238907.c1606171246@nixpkgs.nixlore.dev>
In-Reply-To: <238907@nixpkgs.nixlore.dev>
References: <238907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238907#issuecomment-1606171246
X-GitHub-Login: dtb11288
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update: so I think the problem is the libffmpeg.so under same directory with surfshark binary is used and the autoPatchElfHook somehow mess it up with the system's module ffmpeg
I don't know how to deal with it yet, maybe move the lib files into another nix package and let the hook point to that package ?
