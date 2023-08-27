From: "jordilin" <jordilin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: many `xorg.*` tools are missing `mainProgram`
Date: Sun, 27 Aug 2023 20:04:12 +0000
Message-ID: <249169.c1694749318@nixpkgs.nixlore.dev>
In-Reply-To: <249169@nixpkgs.nixlore.dev>
References: <249169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249169#issuecomment-1694749318
X-GitHub-Login: jordilin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seeing this related warning when running `nixos-rebuild` - xrandr

```
trace: warning: getExe: Package "xrandr-1.5.2" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
```
