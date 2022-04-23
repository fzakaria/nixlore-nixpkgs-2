From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.geographiclib: 1.52 -> 2.0
Date: Sat, 23 Apr 2022 18:31:53 +0000
Message-ID: <169991.r951078587@nixpkgs.nixlore.dev>
In-Reply-To: <169991@nixpkgs.nixlore.dev>
References: <169991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169991#pullrequestreview-951078587
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

downstream dependency failed:
```
error: builder for '/nix/store/7j2s803whx635qc5zrgkz317vq0044dr-python3.10-geopy-2.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'geopy-2.2.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./geopy-2.2.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement geographiclib<2,>=1.49 (from geopy) (from versions: none)
       > ERROR: No matching distribution found for geographiclib<2,>=1.49
       >
       For full logs, run 'nix log /nix/store/7j2s803whx635qc5zrgkz317vq0044dr-python3.10-geopy-2.2.0.drv'.
```
