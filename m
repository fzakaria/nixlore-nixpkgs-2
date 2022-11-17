From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.tide: init at 5.5.1
Date: Thu, 17 Nov 2022 17:16:44 +0000
Message-ID: <201646.c1318955863@nixpkgs.nixlore.dev>
In-Reply-To: <201646@nixpkgs.nixlore.dev>
References: <201646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1318955863
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh strange indeed when specifying an empty fish config via 
```
XDG_CONFIG_HOME=/tmp/.config ./result/bin/fish
```
I get the same error as you. I do not understand why. I'm using the package overlayed in my own config but a bit differently and via home-manager as follow: https://github.com/jocelynthode/nixos-config/blob/dcd510c7071677ceefcca793d821c367bd0a7bd9/modules/base/fish/default.nix#L35 and never had this issue. I need to investigate more
