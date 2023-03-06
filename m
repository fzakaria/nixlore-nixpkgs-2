From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] jetbrains-jdk: add JCEF support
Date: Mon, 06 Mar 2023 14:24:19 +0000
Message-ID: <211001.c1456232762@nixpkgs.nixlore.dev>
In-Reply-To: <211001@nixpkgs.nixlore.dev>
References: <211001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211001#issuecomment-1456232762
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niknetniko This would be really useful to have.

I'm not entirely sure why I was pinged here, as I had no part in creating the original patch, and I am not a maintainer for Intellij, just a user. Perhaps you'll have better luck in finding reviewers/someone who can merge by posting in https://discourse.nixos.org/t/prs-ready-for-review/3032?

Anyway, I tried reviewing locally: Goland could not be built, but I am unsure if this was the case already or not (I don't use 22.11 myself). The last log lines were:


```
/nix/store/zp8vq02cd40x1r1c7r69hizpb7m8rlzz-goland-2022.2.4/goland/plugins/remote-dev-server/bin/launcher.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/96ky1zdkpq871h2d>
/nix/store/zp8vq02cd40x1r1c7r69hizpb7m8rlzz-goland-2022.2.4/goland/bin/remote-dev-server.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/96ky1zdkpq871h2dlk198fz0zvklr1dr->
...
/nix/store/zp8vq02cd40x1r1c7r69hizpb7m8rlzz-goland-2022.2.4/goland/bin/format.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/96ky1zdkpq871h2dlk198fz0zvklr1dr-bash-5.1-p1>
/nix/store/zp8vq02cd40x1r1c7r69hizpb7m8rlzz-goland-2022.2.4/goland/bin/inspect.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/96ky1zdkpq871h2dlk198fz0zvklr1dr-bash-5.1-p>
checking for references to /build/ in /nix/store/zp8vq02cd40x1r1c7r69hizpb7m8rlzz-goland-2022.2.4...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: getting info about '/nix/store/zp8vq02cd40x1r1c7r69hizpb7m8rlzz-goland-2022.2.4/goland/plugins/go-plugin/lib/dlv/linux/dlv': No such file or directory
```
