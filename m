From: "o-az" <o-az@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: @astrojs/language-server
Date: Tue, 26 Mar 2024 01:29:17 +0000
Message-ID: <221330.c2019221889@nixpkgs.nixlore.dev>
In-Reply-To: <221330@nixpkgs.nixlore.dev>
References: <221330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221330#issuecomment-2019221889
X-GitHub-Login: o-az
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
nix shell nixpkgs#"nodePackages.@astrojs/language-server"
```
or
```sh
nix-shell --packages 'nodePackages."@astrojs/language-server"'
```
in `flake.nix`:
```nix
# ...
	nodePackages."@astrojs/language-server"
# ...
```
