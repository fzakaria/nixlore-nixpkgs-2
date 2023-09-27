From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Wed, 27 Sep 2023 18:01:48 +0000
Message-ID: <182128.c1737850092@nixpkgs.nixlore.dev>
In-Reply-To: <182128@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#issuecomment-1737850092
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell ./maintainers/scripts/update.nix --argstr package android-studio
this derivation will be built:
  /nix/store/iwy7kliq4i1v18kwmi4iglj6rwzl05ln-packages.json.drv
building '/nix/store/iwy7kliq4i1v18kwmi4iglj6rwzl05ln-packages.json.drv'...

Going to be running update for following packages:
 - android-studio-stable-2022.3.1.19

Press Enter key to continue...

Running update for:
 - android-studio-stable-2022.3.1.19: UPDATING ...
 - android-studio-stable-2022.3.1.19: ERROR

--- SHOWING ERROR LOG FOR android-studio-stable-2022.3.1.19 ----------------------

sed: -e expression #1, char 41: unknown option to `s'


--- SHOWING ERROR LOG FOR android-studio-stable-2022.3.1.19 ----------------------
The update script for android-studio-stable-2022.3.1.19 failed with exit code 1
```
