From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Fri, 31 Mar 2023 17:39:09 +0000
Message-ID: <224074.c1492350095@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1492350095
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ which pkexec` gives me `/run/wrappers/bin/pkexec` and `rg polkit /etc/nixos` gives me nothing (there are no nixos config files outside of that directory). I'm using KDE which I installed by adding these lines:
```nix
services.xserver.displayManager.sddm.enable = true;
services.xserver.desktopManager.plasma5.enable = true;
  ```
  If I understood correctly this means it should work?  Sorry if I misunderstood something, I'm new to NixOS. Should I post my full config somewhere and link it here?
