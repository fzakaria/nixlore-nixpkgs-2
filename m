From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix GPU acceleration for X
Date: Fri, 18 Aug 2023 15:13:48 +0000
Message-ID: <249853.c1684064804@nixpkgs.nixlore.dev>
In-Reply-To: <249853@nixpkgs.nixlore.dev>
References: <249853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249853#issuecomment-1684064804
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To run it:

```
NIXPKGS_ALLOW_IMPURE=1 nix run --impure github:anilanar/nixpkgs/fix-vscode-gpu-accel-x#vscode
```

Then after it's running, run this to check if GPU acceleration is enabled:

```
NIXPKGS_ALLOW_IMPURE=1 nix run --impure github:anilanar/nixpkgs/fix-vscode-gpu-accel-x#vscode -- --status
```
