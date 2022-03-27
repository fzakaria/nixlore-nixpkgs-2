From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Sun, 27 Mar 2022 17:49:38 +0000
Message-ID: <165303.c1079983218@nixpkgs.nixlore.dev>
In-Reply-To: <165303@nixpkgs.nixlore.dev>
References: <165303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165303#issuecomment-1079983218
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion/plugins/remote-dev-server/bin/launcher.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/dndi916j6yxzfzzj2sma2llhrlwahq06-bash-5.1-p16/bin/sh"
checking for references to /build/ in /nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3...
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
/nix/store/lkk0hf9h4x85mb4lrsf2sh25qm2i4n18-stdenv-linux/setup: line 87: cd: /nix/store/rpk8vd0habrxqfj7mg29yk56gsyvg1b1-clion-2021.3.3/clion-2021.3.3: No such file or directory
error: builder for '/nix/store/ywqpaza1v0wpgvfhvp8a54y8j24kvnbw-clion-2021.3.3.drv' failed with exit code 1;
```

This update broke clion for me. Is anybody testing these changes before they go in? The nixpkgs-review was certainly incomplete.
