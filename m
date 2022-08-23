From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg libinput configuration is ignored
Date: Tue, 23 Aug 2022 16:32:00 +0000
Message-ID: <188046.c1224315428@nixpkgs.nixlore.dev>
In-Reply-To: <188046@nixpkgs.nixlore.dev>
References: <188046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188046#issuecomment-1224315428
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, how this works actually I also have no idea.

Actually, I just remembered. It is this part: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/hardware/libinput.nix#L276-L279

That writes in the `/etc/X11/xorg.conf` instead: https://github.com/NixOS/nixpkgs/blob/50f9b3107a09ed35bbf3f9ab36ad2683619debd2/nixos/modules/services/x11/xserver.nix#L779-L784
