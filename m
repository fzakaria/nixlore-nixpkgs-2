From: "mahmoudajawad" <mahmoudajawad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidenv with option "composeAndroidPackages.cmdLineToolsVersion = "10.0-rc04""
Date: Fri, 11 Aug 2023 04:02:47 +0000
Message-ID: <247436.c1674185043@nixpkgs.nixlore.dev>
In-Reply-To: <247436@nixpkgs.nixlore.dev>
References: <247436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247436#issuecomment-1674185043
X-GitHub-Login: mahmoudajawad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: Thanks to @qbit, who helped me in Matrix channel understand how reviewing contributions work in nix-land. Both are done now, @hadilq.



I'd love to, @hadilq. I'm new to whole nix-land and I'm still exploring my path around. I tried adding following to `inputs` section of `flake.nix` file:
```
  androidenv.nix = "github:hadilq/nixpkgs?ref=androidenv-fix-cmdline-beta-version&dir=pkgs/development/mobile/androidenv";
```
and then ran `nix develop` again but got the following:
```
error: getting status of '/nix/store/564ch77w522sk36zqkd5b6yw0mvwivqy-source/pkgs/development/mobile/androidenv/flake.nix': No such file or directory
```

Any hint on how I can help testing the change will be much appreciated.
