From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onboard: No status icon in GNOME3
Date: Thu, 01 Apr 2021 12:26:28 +0000
Message-ID: <117942.c811871154@nixpkgs.nixlore.dev>
In-Reply-To: <117942@nixpkgs.nixlore.dev>
References: <117942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117942#issuecomment-811871154
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rhoriguchi, but I am a bit confused.

> On Ubuntu it is installed an enabled by default.

Indeed, it as called Ubuntu Appindicators and can be enabled/disables through Extensions application. For some reason i cannot see its status through its GNOME shell extensions page in Firefox, contrary to other system extensions.

On NixOS i installed `appindicator` and some other extensions by including them in  `systemPackages`:
```nix
# configuration.nix
{ config, pkgs, ... }:
{ # ...
  environment.systemPackages = [
    pkgs.gnomeExtensions.appindicator
    # ...
  ];
}
```
For other extensions this was enough, but apparently not for `appindicator`. Could you tell me what is missing exactly? I am not using home-manager.
