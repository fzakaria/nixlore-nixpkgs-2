From: "klautcomputing" <klautcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio-modules-bt breaks pulseaudio
Date: Fri, 19 Mar 2021 21:18:43 +0000
Message-ID: <116956.c803139573@nixpkgs.nixlore.dev>
In-Reply-To: <116956@nixpkgs.nixlore.dev>
References: <116956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116956#issuecomment-803139573
X-GitHub-Login: klautcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found the culprit! Removing:
```
      extraModules = [ pkgs.pulseaudio-modules-bt ];
```
from my pulseaudio config made it work again...
I am going to leave this open because adding a line should not break it :)
