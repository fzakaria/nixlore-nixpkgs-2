From: "John-Colvin" <John-Colvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help updating bluejeans-gui
Date: Thu, 07 Oct 2021 08:31:50 +0000
Message-ID: <140843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140843
X-GitHub-Login: John-Colvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**I would like to do this myself, but I'm getting some errors.**

I fixed the version fetching in https://github.com/NixOS/nixpkgs/pull/140837, but now I am a bit stuck:
```
$ nix-shell maintainers/scripts/update.nix --argstr package bluejeans-gui

Going to be running update for following packages:
 - bluejeans-2.23.0.39

Press Enter key to continue...

Running update for:
 - bluejeans-2.23.0.39: UPDATING ...
 - bluejeans-2.23.0.39: ERROR

--- SHOWING ERROR LOG FOR bluejeans-2.23.0.39 ----------------------

error: undefined variable 'outPath' at (string):1:86
sed: -e expression #1, char 45: unterminated `s' command


--- SHOWING ERROR LOG FOR bluejeans-2.23.0.39 ----------------------

Packages updated!
```
No change to the actual package file is seen. I was able to work out that those errors are coming from inside `update-source-version` but that's as far as I got.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: bluejeans-gui

current version: 2.23.0.39
desired version: 2.24.0.89

###### Notify maintainers

maintainers: @veprbl (tagging because just merged my bluejeans version fetch PR (https://github.com/NixOS/nixpkgs/pull/140837)) and @ymatsiuk (tagging because seems to have committed to the package recently)

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140843
