From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HiDPI support in Steam
Date: Fri, 21 Jul 2023 05:03:54 +0000
Message-ID: <133715.c1644985844@nixpkgs.nixlore.dev>
In-Reply-To: <133715@nixpkgs.nixlore.dev>
References: <133715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133715#issuecomment-1644985844
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I still get a 1x scale client on Gnome/Sway in 23.05... but at least now the client gives us more options.

I'm using a HiDPI laptop and all external displays would be large enough to be comfortable at 2x scale even if they are not HiDPI... so I'm just going to force steam into 2x scale all the time... this works after a restart... in hindsight a relogin should also work.

```
  environment.sessionVariables = {
    STEAM_FORCE_DESKTOPUI_SCALING = "2";
  };
```

Then `nixos-rebuild switch`
