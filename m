From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trezor: 0.12.4 -> 0.13.0
Date: Fri, 10 Dec 2021 02:03:56 +0000
Message-ID: <149912.r828373888@nixpkgs.nixlore.dev>
In-Reply-To: <149912@nixpkgs.nixlore.dev>
References: <149912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149912#pullrequestreview-828373888
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be new failiure trezor_agent:
```
error: builder for '/nix/store/3m6by65aqahi216fmp38y0gwbqlxdgw6-python3.8-trezor_agent-0.11.0.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'trezor_agent-0.11.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/trezor_agent-0.11.0/dist /build/trezor_agent-0.11.0
       > Processing ./trezor_agent-0.11.0-py3-none-any.whl
       > Requirement already satisfied: libagent>=0.14.0 in /nix/store/2bff0wygksh8ihkimgim3hkn390ga8l0-python3.8-libagent-0.14.1/lib/python3.8/site-packages (from trezor-agent==0.11.0) (0.14.1)
       > ERROR: Could not find a version that satisfies the requirement trezor[hidapi]<0.13,>=0.12.0 (from trezor-agent) (from versions: none)
       > ERROR: No matching distribution found for trezor[hidapi]<0.13,>=0.12.0
       For full logs, run 'nix log /nix/store/3m6by65aqahi216fmp38y0gwbqlxdgw6-python3.8-trezor_agent-0.11.0.drv'.
```
