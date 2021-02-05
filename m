From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add specialisation.<name>.configuration type
Date: Fri, 05 Feb 2021 16:26:07 +0000
Message-ID: <111456.c774137405@nixpkgs.nixlore.dev>
In-Reply-To: <111456@nixpkgs.nixlore.dev>
References: <111456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111456#issuecomment-774137405
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why or how, but with this, the `nginx` test in `nixos/tests` fails to evaluate with:
```
error: The option `services.nginx.virtualHosts.localhost.root' has conflicting definition values:
- In `<unknown-file>': <derivation /nix/store/pbfyh5b86m14f3vkqz7gb8anfiyz2bmc-testdir.drv>
- In `<unknown-file>': <derivation /nix/store/jz45f8nkvqb82iim1s192349c28lbm4b-testdir2.drv>
(use '--show-trace' to show detailed location information)
```
cc @Infinisil as you're the `specialisation.` guy AFAIR
