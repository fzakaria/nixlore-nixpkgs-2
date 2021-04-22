From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 3.28.1 -> 3.29.0
Date: Thu, 22 Apr 2021 07:02:44 +0000
Message-ID: <120153.c824594102@nixpkgs.nixlore.dev>
In-Reply-To: <120153@nixpkgs.nixlore.dev>
References: <120153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120153#issuecomment-824594102
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120153` at 30f7281d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buildkite-agent (buildkite-agent3)

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'bootstrap/shell/shell.go'
Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:34:0:
```
   |
34 |     description = "Build runner for buildkite.com";
   | ^
```
--------

Result of `nixpkgs-review pr 120153` at 30f7281d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- buildkite-agent (buildkite-agent3)

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/bin/bash' doesn't match anything in file 'bootstrap/shell/shell.go'
Near pkgs/development/tools/continuous-integration/buildkite-agent/default.nix:34:0:
```
   |
34 |     description = "Build runner for buildkite.com";
   | ^
```
