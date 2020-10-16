From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aws-lambda-builders: 0.9.0 -> 1.1.0
Date: Fri, 16 Oct 2020 06:48:22 +0000
Message-ID: <100590.r510195192@nixpkgs.nixlore.dev>
In-Reply-To: <100590@nixpkgs.nixlore.dev>
References: <100590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100590#pullrequestreview-510195192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

breaks aws-sam-cli
```
https://github.com/NixOS/nixpkgs/pull/100590
1 package failed to build:
aws-sam-cli

3 packages built:
python27Packages.aws-lambda-builders python37Packages.aws-lambda-builders python38Packages.aws-lambda-builders
```
```
  ERROR: Could not find a version that satisfies the requirement aws-lambda-builders==0.9.0 (from aws-sam-cli==1.0.0rc1) (from versions: none)
  ERROR: No matching distribution found for aws-lambda-builders==0.9.0 (from aws-sam-cli==1.0.0rc1)
```
