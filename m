From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux 5.18 fails to build
Date: Wed, 25 May 2022 16:09:01 +0000
Message-ID: <174480.c1137483690@nixpkgs.nixlore.dev>
In-Reply-To: <174480@nixpkgs.nixlore.dev>
References: <174480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174480#issuecomment-1137483690
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I tried it on a branch called `fix/try-xaverdh-branch`](https://github.com/johnrichardrinehart/JohnOS/compare/main...fix/try-xaverdh-branch#diff-206b9ce276ab5971a2489d75eb1b12999d4bf3843b7988cbe8d687cfde61dea0R13). But, it still fails:
```bash
$ nix build github:johnrichardrinehart/johnos/fix/try-xaverdh-branch#nixosConfigurations.simple-live-iso.pkgs.JohnOS-kernel.kernel
error: builder for '/nix/store/0r8xc9rwynxcwq9xvn3pwiw0r9z96lc0-linux-config-5.18.drv' failed with exit code 255;
       last 10 log lines:
       > GOT: #
       > GOT: # configuration written to .config
       > GOT: #
       > GOT: make[1]: Leaving directory '/build/linux-5.18/build'
       > GOT: make: Leaving directory '/build/linux-5.18'
       > warning: unused option: ASHMEM
       > error: unused option: DEBUG_INFO
       > warning: unused option: DEBUG_INFO_BTF
       > warning: unused option: DEBUG_STACKOVERFLOW
       > error: unused option: NFSD_V3
       For full logs, run 'nix log /nix/store/0r8xc9rwynxcwq9xvn3pwiw0r9z96lc0-linux-config-5.18.drv'.
error: 1 dependencies of derivation '/nix/store/fzwvm71gpakhzipb6bkg9ga6jdspim21-linux-5.18.drv' failed to build
```
