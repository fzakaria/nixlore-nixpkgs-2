From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5_1_10: 1.10.6 -> 1.10.9
Date: Mon, 04 Jul 2022 13:41:46 +0000
Message-ID: <180085.c1173837503@nixpkgs.nixlore.dev>
In-Reply-To: <180085@nixpkgs.nixlore.dev>
References: <180085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180085#issuecomment-1173837503
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing log:
```
error: builder for '/nix/store/mfss4z6837kdd3kkccw4vlcvhk91ciaw-python3.9-treex-0.6.10.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./treex-0.6.10-py3-none-any.whl
       > Requirement already satisfied: flax<0.5.0,>=0.4.0 in /nix/store/zfqpfyzgyy26nf5n45rdih706i4250vb-python3.9-flax-0.4.1/lib/python3.9/site-packages (from treex==0.6.10) (0.4.1)
       > Requirement already satisfied: rich in /nix/store/x00i7cpmjr250n2vil87scb91h5vfwy6-python3.9-rich-12.4.4/lib/python3.9/site-packages (from treex==0.6.10) (12.4.4)
       > ERROR: Could not find a version that satisfies the requirement certifi<2022.0.0,>=2021.10.8 (from treex) (from versions: none)
       > ERROR: No matching distribution found for certifi<2022.0.0,>=2021.10.8
       >
       For full logs, run 'nix log /nix/store/mfss4z6837kdd3kkccw4vlcvhk91ciaw-python3.9-treex-0.6.10.drv'.
error: 1 dependencies of derivation '/nix/store/rjl0h0w4dghkigndm50mwrzz99wmj7qk-python3.9-elegy-0.8.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sgg6jzphq7pxag2vrz6vl231hx25f3cy-review-shell.drv' failed to build
```
Seems unrelated to the pr.
