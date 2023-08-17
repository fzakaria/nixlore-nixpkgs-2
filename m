From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitless: 0.8.8 -> 0.9.17
Date: Thu, 17 Aug 2023 19:31:31 +0000
Message-ID: <249787.rc1297650734@nixpkgs.nixlore.dev>
In-Reply-To: <249787.patch.51f2cfd303c4@nixpkgs.nixlore.dev>
References: <249787@nixpkgs.nixlore.dev> <249787.patch.51f2cfd303c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249787#discussion_r1297650734
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitless/default.nix b/pkgs/applications/version-management/gitless/default.nix
> @@ -21,6 +21,7 @@ python3.pkgs.buildPythonApplication rec {
>      sh
>      pygit2
>      clint

```suggestion
```

I think you can also remove clint dependency as it has been removed upstream from the requirements.txt, see https://github.com/goldstar611/gitless/commit/516d96187cad6f1e4c5dea6861e625c15be41ca5
