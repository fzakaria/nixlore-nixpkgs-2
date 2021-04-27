From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 1.14.0 -> 1.23.0
Date: Tue, 27 Apr 2021 17:47:04 +0000
Message-ID: <120896.c827793767@nixpkgs.nixlore.dev>
In-Reply-To: <120896@nixpkgs.nixlore.dev>
References: <120896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120896#issuecomment-827793767
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120896` at b1abe322 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- aws-sam-cli

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'python-dateutil~=2.6, <2.8.1' doesn't match anything in file 'requirements/base.txt'
Near pkgs/development/tools/aws-sam-cli/default.nix:53:0:
```
   |
53 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'boto3~=1.14.23' doesn't match anything in file 'requirements/base.txt'
Near pkgs/development/tools/aws-sam-cli/default.nix:53:0:
```
   |
53 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
--------

Result of `nixpkgs-review pr 120896` at b1abe322 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- aws-sam-cli

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'boto3~=1.14.23' doesn't match anything in file 'requirements/base.txt'
Near pkgs/development/tools/aws-sam-cli/default.nix:53:0:
```
   |
53 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'python-dateutil~=2.6, <2.8.1' doesn't match anything in file 'requirements/base.txt'
Near pkgs/development/tools/aws-sam-cli/default.nix:53:0:
```
   |
53 |     description = "CLI tool for local development and testing of Serverless applications";
   | ^
```
