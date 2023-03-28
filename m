From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 3.0.18 -> 3.0.21
Date: Tue, 28 Mar 2023 11:14:59 +0000
Message-ID: <221297.c1486669092@nixpkgs.nixlore.dev>
In-Reply-To: <221297@nixpkgs.nixlore.dev>
References: <221297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221297#issuecomment-1486669092
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FTBF fpr aarch64-linux
> 
> ```
> # github.com/ProtonMail/proton-bridge/v3/cmd/Desktop-Bridge
> /nix/store/8mkiaqipr8d434kbs0ah0my6k4m002j1-go-1.19.7/share/go/pkg/tool/linux_arm64/link: running g++ failed: exit status 1
> /nix/store/didj9sv4gfv0dgq2k5hrayr4r5jpkfl9-binutils-2.40/bin/ld: cannot find -lparser: No such file or directory
> /nix/store/didj9sv4gfv0dgq2k5hrayr4r5jpkfl9-binutils-2.40/bin/ld: cannot find -lparser_gen: No such file or directory
> /nix/store/didj9sv4gfv0dgq2k5hrayr4r5jpkfl9-binutils-2.40/bin/ld: cannot find -lproto: No such file or directory
> /nix/store/didj9sv4gfv0dgq2k5hrayr4r5jpkfl9-binutils-2.40/bin/ld: cannot find -lprotobuf: No such file or directory
> /nix/store/didj9sv4gfv0dgq2k5hrayr4r5jpkfl9-binutils-2.40/bin/ld: cannot find -lantlr4-runtime: No such file or directory
> collect2: error: ld returned 1 exit status
> error: builder for '/nix/store/7j8rprgdnrq59a3qf8jahkvmsxhxqw0w-protonmail-bridge-3.0.21.drv' failed with exit code 1;
> ```

IIUC next version will no longer have c++ embed so it might just works without too much packaging hassle very soon.
