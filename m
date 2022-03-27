From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --flake <remote-flake-url> doesn't seem to work
Date: Sun, 27 Mar 2022 12:37:55 +0000
Message-ID: <165828.c1079922847@nixpkgs.nixlore.dev>
In-Reply-To: <165828@nixpkgs.nixlore.dev>
References: <165828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165828#issuecomment-1079922847
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I tried

```
$ nixos-rebuild switch --flake sourcehut:~eliasnaur/cattle#themachine
building the system configuration...
error: input 'sourcehut:~eliasnaur/cattle#nixosConfigurations."themachine".config.system.build.toplevel' is unsupported
```

perhaps you meant something else?
