From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pantheon-tweaks
Date: Mon, 23 Aug 2021 14:32:33 +0000
Message-ID: <115222.c903829309@nixpkgs.nixlore.dev>
In-Reply-To: <115222@nixpkgs.nixlore.dev>
References: <115222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115222#issuecomment-903829309
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak @kisik21 Did some initial work for this (https://github.com/bobby285271/nixpkgs/commit/eed53474a2a9b6d7ab4f67edaad98fc850137cb4), would you like to try that?

Will need Pantheon 6 (#130380) and following line in your NixOS configuration file:

```nix
services.xserver.desktopManager.pantheon.extraSwitchboardPlugs = [ pkgs.pantheon.pantheon-tweaks ];
```

**Update: I will move this out from the pantheon namespace when creating the PR due to reasons below.**
