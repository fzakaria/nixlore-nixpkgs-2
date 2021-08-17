From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.1 -> 5.2
Date: Tue, 17 Aug 2021 18:28:17 +0000
Message-ID: <109870.c900533472@nixpkgs.nixlore.dev>
In-Reply-To: <109870@nixpkgs.nixlore.dev>
References: <109870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109870#issuecomment-900533472
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trying to update to `v5.3` via overlays I get the following error:
```sh
Builder called die: Cannot wrap '/nix/store/99drq22rvrxsigzalra0d80kj5f83p17-jabref-5.1/lib/runtime/bin/java' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/mnrankjvp65m4gr6yq92ghdd5i0mj9lc-hook/nix-support/setup-hook
36 makeWrapper /nix/store/mnrankjvp65m4gr6yq92ghdd5i0mj9lc-hook/nix-support/setup-hook
1330 genericBuild /nix/store/7gdji02y6rbnzv5mcxcf3mwksk785y8j-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
