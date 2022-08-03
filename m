From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: init at 3.2.2
Date: Wed, 03 Aug 2022 12:56:54 +0000
Message-ID: <184675.c1203915219@nixpkgs.nixlore.dev>
In-Reply-To: <184675@nixpkgs.nixlore.dev>
References: <184675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184675#issuecomment-1203915219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to test:
> 
> ```nix
> {
>   systemd.packages = [ pkgs.stratisd ];
>   services.dbus.packages = [ pkgs.stratisd ];
>   services.udev.packages = [ pkgs.stratisd ];
>   systemd.services.stratisd.wantedBy = [ "sysinit.target" ];
> }
> ```

We should move that into a nixos module, right?
