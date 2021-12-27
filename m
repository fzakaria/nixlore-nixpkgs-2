From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.homeassistant: build homeassistant package (proposal)
Date: Mon, 27 Dec 2021 18:14:42 +0000
Message-ID: <152331.c1001686250@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331#issuecomment-1001686250
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some simple code for installing custom components that might be worth exploring separately.

Ideally it would boil down to something like

```
  services.home-assistant.customComponents = [ pkgs.custom_component_foo` ];
```

And the output would be linked into the appropriate directory.
