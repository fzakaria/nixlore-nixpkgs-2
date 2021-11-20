From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xmlschema: 1.8.1 -> 1.8.2
Date: Sat, 20 Nov 2021 08:43:53 +0000
Message-ID: <146704.c974617089@nixpkgs.nixlore.dev>
In-Reply-To: <146704@nixpkgs.nixlore.dev>
References: <146704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146704#issuecomment-974617089
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146704` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- banking
- cyclonedx-python
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- python38Packages.fints
- python38Packages.pysaml2
- python38Packages.sepaxml
- python38Packages.xmlschema
- python39Packages.fints
- python39Packages.pysaml2
- python39Packages.sepaxml
- python39Packages.xmlschema
```bash
error: builder for '/nix/store/iwlz9dvwjvw995kfmqgzw2q1xm2wqp1m-python3.9-xmlschema-1.8.2.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'xmlschema-1.8.2.dist-info/top_level.txt'
       > adding 'xmlschema-1.8.2.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./xmlschema-1.8.2-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement elementpath<3.0.0,>=2.4.0 (from xmlschema) (from versions: none)
       > ERROR: No matching distribution found for elementpath<3.0.0,>=2.4.0
       For full logs, run 'nix log /nix/store/iwlz9dvwjvw995kfmqgzw2q1xm2wqp1m-python3.9-xmlschema-1.8.2.drv'.
```
Depends on https://github.com/NixOS/nixpkgs/pull/145948
