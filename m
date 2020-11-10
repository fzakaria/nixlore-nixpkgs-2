From: "jdnixx" <jdnixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Dev
Date: Tue, 10 Nov 2020 07:41:27 +0000
Message-ID: <101223.c724523616@nixpkgs.nixlore.dev>
In-Reply-To: <101223@nixpkgs.nixlore.dev>
References: <101223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101223#issuecomment-724523616
X-GitHub-Login: jdnixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zanculmarktum here's what I get:
```
strip is /nix/store/p792j5f44l3f0xi7ai5jllwnxqwnka88-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sgm01jabgf4f8hwggy2jj0sgw06gpj1r-microsoft-edge-dev-88.0.673.0/bin
patching script interpreter paths in /nix/store/sgm01jabgf4f8hwggy2jj0sgw06gpj1r-microsoft-edge-dev-88.0.673.0
/nix/store/sgm01jabgf4f8hwggy2jj0sgw06gpj1r-microsoft-edge-dev-88.0.673.0/opt/microsoft/msedge-dev/xdg-settings: interpreter directive changed from "/bin/sh" to "/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/sh"
/nix/store/sgm01jabgf4f8hwggy2jj0sgw06gpj1r-microsoft-edge-dev-88.0.673.0/opt/microsoft/msedge-dev/microsoft-edge-dev: interpreter directive changed from "/bin/bash" to "/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash"
/nix/store/sgm01jabgf4f8hwggy2jj0sgw06gpj1r-microsoft-edge-dev-88.0.673.0/opt/microsoft/msedge-dev/xdg-mime: interpreter directive changed from "/bin/sh" to "/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/sgm01jabgf4f8hwggy2jj0sgw06gpj1r-microsoft-edge-dev-88.0.673.0...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
building '/nix/store/dd7niwfw4cgakjx02jy99wh31l2ld0qx-user-environment.drv'...
created 3 symlinks in user environment
```
