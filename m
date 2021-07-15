From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: Missing toolbar icons
Date: Thu, 15 Jul 2021 20:57:17 +0000
Message-ID: <130034.c881008281@nixpkgs.nixlore.dev>
In-Reply-To: <130034@nixpkgs.nixlore.dev>
References: <130034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130034#issuecomment-881008281
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. After adding 

```
services.cinnamon.apps.enable = true;
services.xserver.desktopManager.cinnamon.enable = true;
```

to my configuration, virt-manager got its icons. I could see that the options above installed some additional icon themes. It seems humanity-icon-theme is the right one that contains all the icons needed by virt-manager.

So is some dependency missing in virt-manager?
