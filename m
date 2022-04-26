From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs inside docker image using dockerTools.buildImage cannot start in NixOS (but starts in Ubuntu)
Date: Tue, 26 Apr 2022 06:40:27 +0000
Message-ID: <170279.c1109407166@nixpkgs.nixlore.dev>
In-Reply-To: <170279@nixpkgs.nixlore.dev>
References: <170279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170279#issuecomment-1109407166
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anybody else wants to confirm, you can build the docker image from here: https://github.com/MatrixAI/TypeScript-Demo-Lib.

```
nix-build ./release.nix --attr docker
```

Note that the repo is a more sophisticated version of the above expression. I simplified the above expression to make the issue report easier.
