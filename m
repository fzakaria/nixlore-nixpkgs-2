From: "puzzelpunk" <puzzelpunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Sun, 10 Apr 2022 23:26:51 +0000
Message-ID: <153072.c1094408963@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1094408963
X-GitHub-Login: puzzelpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@austinbutler 

Just tested this in my `configuration.nix` and it seems to be a decent work around for the issue you had with GDM.

```
services.xserver.displayManager.gdm.wayland = false;
```

I believe you'll have to restart `display-manager.service` first before this will take effect.
