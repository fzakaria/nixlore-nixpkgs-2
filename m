From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: Packaging the Flutter engine
Date: Thu, 17 Nov 2022 01:20:03 +0000
Message-ID: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
At the moment, the Flutter package uses the prebuilt engine from Google, downloaded by the SDK.
This is not ideal, as prebuilt engine artifacts require patching for Nix(OS) compatibility.

It'd be great if we could build the Flutter engine from source.

Useful references:

- https://github.com/flutter/flutter/wiki/Setting-up-the-Engine-development-environment
- https://github.com/flutter/flutter/wiki/Compiling-the-engine
- https://github.com/flutter/engine/blob/dda667f8f093599e99a81124fc5b578fe9b13134/CONTRIBUTING.md

**Metadata**

* homepage URL: https://github.com/flutter/engine
* source URL: https://github.com/flutter/engine
* license: bsd
* platforms: linux, darwin

(cc: @mkg20001 @dotlambda)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201574
