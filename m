From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Sat, 24 Apr 2021 23:58:00 +0000
Message-ID: <91218.c826168906@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-826168906
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ulysses4ever Just import the file in your configuration.nix,

`configuration.nix`
```
{ config, pkgs, ... }:

{
    imports = [ ./xdg.nix ];
    
    # ...
}
```

Then rebuild..
