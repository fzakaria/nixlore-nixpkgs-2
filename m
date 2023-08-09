From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi: 3.72.2 -> 3.77.1
Date: Wed, 09 Aug 2023 20:33:17 +0000
Message-ID: <247857.c1672108291@nixpkgs.nixlore.dev>
In-Reply-To: <247857@nixpkgs.nixlore.dev>
References: <247857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247857#issuecomment-1672108291
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
error: hash mismatch in fixed-output derivation '/nix/store/61qwf3cb0ijrjlm0krv62j9892j7f0sw-pulumi-language-go-3.77.1-go-modules.drv':
         specified: sha256-6/umLzw7HMplP/cJknBsWmiwAnc+YM4tIz4Zl2QMTOQ=
            got:    sha256-i4gqh0VHVJ3JfRAl7izhNbjdP8jf7C9ix3qFjaCK458=
error: 1 dependencies of derivation '/nix/store/qc5kafk8kzc6gfbxx12v939r9ldxmidz-pulumi-language-go-3.77.1.drv' failed to build
error: hash mismatch in fixed-output derivation '/nix/store/rdmc4fwl0fa6452bqlaw5rzfp823pr8s-pulumi-language-nodejs-3.77.1-go-modules.drv':
         specified: sha256-3kDWb+1aebV2D+Nm5bkhKrJZMe/lD0ltFQ7p+Bfk644=
            got:    sha256-nncrl6fsf90dWr8kgOJFsA2zbLUqOH72mae+S1ssuE4=
error: 1 dependencies of derivation '/nix/store/8q5fxjfmrcaj35na70rq38qnzpkchvr4-pulumi-language-nodejs-3.77.1.drv' failed to build
error: builder for '/nix/store/8kgddwprf6ijwkapapb382yahw1ci802-python3.11-pulumi-3.77.1.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.macosx-10.12-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.11-pulumi-3.77.1.drv-0/pulumi/sdk/python/lib/dist /private/tmp/nix-build-python3.11-pulumi-3.77.1.drv-0/pulumi/sdk/python/lib
       > Processing ./pulumi-3.77.1-py3-none-any.whl
       > Requirement already satisfied: protobuf~=4.21 in /nix/store/gkh18xi8rhj309svy7gjz5msi7k2vxff-python3.11-protobuf-4.21.12/lib/python3.11/site-packages (from pulumi==3.77.1) (4.21.12)
       > ERROR: Could not find a version that satisfies the requirement grpcio==1.56.0 (from pulumi) (from versions: none)
       > ERROR: No matching distribution found for grpcio==1.56.0
       > 
       For full logs, run 'nix log /nix/store/8kgddwprf6ijwkapapb382yahw1ci802-python3.11-pulumi-3.77.1.drv'.
error: 1 dependencies of derivation '/nix/store/l9b2qaa7dn9gm4n0dlaw1g723ci5039v-python3.11-pulumi-aws-5.42.0.drv' failed to build
error: builder for '/nix/store/7x4pyg77dsi5qv1xb5ipzmmxjmyy80gv-python3.10-pulumi-3.77.1.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'pulumi/runtime/proto/codegen/mapper_pb2_grpc.py'
       > adding 'pulumi-3.77.1.dist-info/METADATA'
       > adding 'pulumi-3.77.1.dist-info/WHEEL'
       > adding 'pulumi-3.77.1.dist-info/top_level.txt'
       > adding 'pulumi-3.77.1.dist-info/RECORD'
       > removing build/bdist.macosx-10.12-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.10-pulumi-3.77.1.drv-0/pulumi/sdk/python/lib/dist /private/tmp/nix-build-python3.10-pulumi-3.77.1.drv-0/pulumi/sdk/python/lib
       For full logs, run 'nix log /nix/store/7x4pyg77dsi5qv1xb5ipzmmxjmyy80gv-python3.10-pulumi-3.77.1.drv'.
```
