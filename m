From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git gui` no longer available in 22.05
Date: Tue, 18 Oct 2022 15:22:18 +0000
Message-ID: <196548.c1282572242@nixpkgs.nixlore.dev>
In-Reply-To: <196548@nixpkgs.nixlore.dev>
References: <196548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196548#issuecomment-1282572242
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git citool` is a alias for `git gui citool` https://git-scm.com/docs/git-gui/#Documentation/git-gui.txt-codegitcitoolcode

```
nix shell "github:nixos/nixpkgs/release-22.05#gitFull"
git gui
```
![image](https://user-images.githubusercontent.com/56650223/196472826-2b5115c3-ca97-4583-85ec-39b74099f646.png)
and it doesn't work outside of the shell
