From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Package.fs: fix tests
Date: Sun, 06 Dec 2020 18:24:45 +0000
Message-ID: <106083.c739542551@nixpkgs.nixlore.dev>
In-Reply-To: <106083@nixpkgs.nixlore.dev>
References: <106083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106083#issuecomment-739542551
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all of these were failing before:
```
https://github.com/NixOS/nixpkgs/pull/106083
2 packages failed to build:
python39Packages.afdko python39Packages.nototools

11 packages built:
python39Packages.booleanoperations python39Packages.defcon python39Packages.fontmath python39Packages.fontparts python39Packages.fontpens python39Packages.fonttools python39Packages.fs python39Packages.fs-s3fs python39Packages.mutatormath python39Packages.psautohint python39Packages.ufoprocessor
```
