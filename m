From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Thu, 04 Nov 2021 22:38:01 +0000
Message-ID: <143689.c961485670@nixpkgs.nixlore.dev>
In-Reply-To: <143689@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#issuecomment-961485670
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get:

```
error: builder for '/nix/store/l3j4higb31r703cmg98f90s7c6vprnrc-python3.9-botocore-2.0.0dev155.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'botocore-2.0.0.dev155.dist-info/top_level.txt'
       > adding 'botocore-2.0.0.dev155.dist-info/RECORD'
       > removing build/bdist.macosx-10.6-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-python3.9-botocore-2.0.0dev155.drv-0/source/dist /private/tmp/nix-build-python3.9-botocore-2.0.0dev155.drv-0/source
       > Processing ./botocore-2.0.0.dev155-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement awscrt==0.12.4 (from botocore) (from versions: none)
       > ERROR: No matching distribution found for awscrt==0.12.4
       For full logs, run 'nix log /nix/store/l3j4higb31r703cmg98f90s7c6vprnrc-python3.9-botocore-2.0.0dev155.drv'.
error: 1 dependencies of derivation '/nix/store/bnrn5fjcgx7pb887z52sljgfnxczlkgp-python3.9-s3transfer-0.4.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/935g6ybxg2xx49q39177fkxxj1h2i4mb-awscli2-2.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ma7nh29vlj9vikg3i5pn7biabxdf85wx-review-shell.drv' failed to build
```
