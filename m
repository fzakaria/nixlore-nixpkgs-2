From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: Fix build
Date: Tue, 30 Jul 2024 19:33:16 +0000
Message-ID: <249379.c2259066022@nixpkgs.nixlore.dev>
In-Reply-To: <249379@nixpkgs.nixlore.dev>
References: <249379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249379#issuecomment-2259066022
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fail on modern macOS due to trying to write to the (non-existent) home directory.

```
       > Build Preparation
       > Couldn't create workspace arena folder '/var/empty/Library/Developer/Xcode/DerivedData/SwiftFormat-hajpfumuugmdlbdnzikitboqvztg': You don’t have permission to save the file “SwiftFormat-hajpfumuugmdlbdnzikitboqvztg” in the folder “DerivedData”.
       >
       > ** BUILD FAILED **
       >
       > 
```
