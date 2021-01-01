From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.16.2 -> 1.17.0
Date: Fri, 01 Jan 2021 20:00:46 +0000
Message-ID: <108130.c753375030@nixpkgs.nixlore.dev>
In-Reply-To: <108130@nixpkgs.nixlore.dev>
References: <108130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108130#issuecomment-753375030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nixpkgs-review I get:

```
Automatic merge went well; stopped before committing as requested
error: stack overflow (possible infinite recursion)
nix --experimental-features nix-command eval --json --impure --expr (import /nix/store/a2830lip28sdarkfqqwq1z0jvxg7xx6p-nixpkgs-review-2.5.0/lib/python3.8/site-packages/nixpkgs_review/nix/evalAttrs.nix /tmp/tmp6fwe58ny) failed to run, /tmp/tmp6fwe58ny was stored inspection
https://github.com/NixOS/nixpkgs/pull/108130 failed to build
```
