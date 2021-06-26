From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: add plugin wrapper
Date: Sat, 26 Jun 2021 19:38:55 +0000
Message-ID: <125308.c869052031@nixpkgs.nixlore.dev>
In-Reply-To: <125308@nixpkgs.nixlore.dev>
References: <125308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125308#issuecomment-869052031
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> :b wrapOBS.override { obs-studio = pkgs.writeShellScriptBin "obs" "echo 'Hello, world!'"; } {}

this derivation produced the following outputs:
  out -> /nix/store/6w1n94x6hav4v5sqdmbqki91fdqi2xil-wrapped-obs

v@january ~> /nix/store/6w1n94x6hav4v5sqdmbqki91fdqi2xil-wrapped-obs/bin/obs
Hello, world!
```
