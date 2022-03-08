From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: init at 0.0.10
Date: Tue, 08 Mar 2022 02:51:15 +0000
Message-ID: <162984.c1061352304@nixpkgs.nixlore.dev>
In-Reply-To: <162984@nixpkgs.nixlore.dev>
References: <162984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162984#issuecomment-1061352304
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to build lapce on MacOS, it seems need a GUI XCode, the app need more than 10G! Maybe I should  temporarily set this package broken on Mac.

```console
/private/tmp/nix-build-MoltenVK-1.1.8.drv-0/source/MoltenVKShaderConverter /private/tmp/nix-build-MoltenVK-1.1.8.drv-0/source
xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
error: builder for '/nix/store/16qxli1c25r71wkvkjgqixgva7ig6yxq-MoltenVK-1.1.8.drv' failed with exit code 1;
       last 10 log lines:
       > patching file Scripts/create_dylib.sh
       > applying patch /nix/store/vngw9yn1zixp3rvlflyssk363v7jx6vy-gitRevHeaderStability.patch
       > patching file Scripts/gen_moltenvk_rev_hdr.sh
       > applying patch /nix/store/d52xs0drw0k3zh4lspdj6zix4nlkb4d3-MoltenVKShaderConverter.xcodeproj.patch
       > patching file MoltenVKShaderConverter/MoltenVKShaderConverter.xcodeproj/project.pbxproj
       > applying patch /nix/store/26ph4zgsnzgk7g9gmwfm2742ys02nrhi-MoltenVK.xcodeproj.patch
       > patching file MoltenVK/MoltenVK.xcodeproj/project.pbxproj
       > building
       > /private/tmp/nix-build-MoltenVK-1.1.8.drv-0/source/MoltenVKShaderConverter /private/tmp/nix-build-MoltenVK-1.1.8.drv-0/source
       > xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
       For full logs, run 'nix log /nix/store/16qxli1c25r71wkvkjgqixgva7ig6yxq-MoltenVK-1.1.8.drv'.
error: 1 dependencies of derivation '/nix/store/75lwzccx3k4hl71xi4znr1ik0wkv98nr-vulkan-loader-1.2.198.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q2lx5nx9j4b9pi6gxdvinji0vj05wwv6-lapce-0.0.10.drv' failed to build
```
