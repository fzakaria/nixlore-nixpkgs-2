From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lookatme: reintroduce at 2.5.0
Date: Fri, 06 Jan 2023 12:45:16 +0000
Message-ID: <209302.c1373577864@nixpkgs.nixlore.dev>
In-Reply-To: <209302@nixpkgs.nixlore.dev>
References: <209302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209302#issuecomment-1373577864
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still have failing builds for Python3.9, so I'm keeping it a draft until that's fixed and I've tested on x86_64-darwin.

    error: builder for '/nix/store/a6b35i1kzy62730p5xyq3fibi7vz0sry-python3.9-lookatme-2.5.0.drv' failed with exit code 1;
           last 10 log lines:
           > adding 'lookatme-_VERSION_.dist-info/RECORD'
           > removing build/bdist.linux-x86_64/wheel
           > Finished executing setuptoolsBuildPhase
           > installing
           > Executing pipInstallPhase
           > /build/source/dist /build/source
           > Processing ./lookatme-_VERSION_-py3-none-any.whl
           > ERROR: Could not find a version that satisfies the requirement mistune<1,>=0.8 (from lookatme) (from versions: none)
           > ERROR: No matching distribution found for mistune<1,>=0.8
           >
           For full logs, run 'nix log /nix/store/a6b35i1kzy62730p5xyq3fibi7vz0sry-python3.9-lookatme-2.5.0.drv'.
    error: 1 dependencies of derivation '/nix/store/bplnga6rjhv0h71a9z1drk2z72zrv160-env.drv' failed to build
    error: 1 dependencies of derivation '/nix/store/rjr1mh7ynvcnc6k9jswhs3p2g186svls-review-shell.drv' failed to build
    2 packages marked as broken and skipped:
    python310Packages.hug python39Packages.hug

    1 package failed to build:
    python39Packages.lookatme
