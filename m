From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.mlflow: 1.25.1 -> 1.26.0
Date: Tue, 24 May 2022 18:58:59 +0000
Message-ID: <174254.c1136323977@nixpkgs.nixlore.dev>
In-Reply-To: <174254@nixpkgs.nixlore.dev>
References: <174254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174254#issuecomment-1136323977
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff have we missed a backport? Note the x86_64-darwin failure:

```
> ERROR: Could not find a version that satisfies the requirement packaging (from mlflow) (from versions: none)
> ERROR: No matching distribution found for packaging
```
