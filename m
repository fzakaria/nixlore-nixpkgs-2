From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: fix build for darwin
Date: Tue, 01 Sep 2020 13:46:27 +0000
Message-ID: <95826.c684865681@nixpkgs.nixlore.dev>
In-Reply-To: <95826@nixpkgs.nixlore.dev>
References: <95826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95826#issuecomment-684865681
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed for me with:
```
$ nix-build -A qt5.qtwebengine
...
Using Xcode version , but at least version 8.3.3 is required to build Qt WebEngine.
QtWebEngine will not be built.
...
```
But I have Xcode 10.1:
```
$ xcodebuild -version
Xcode 10.1
Build version 10B61
```
What is going wrong?
