From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Tue, 25 Apr 2023 12:40:37 +0000
Message-ID: <201027.c1521721935@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1521721935
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in the future (that means different pr, since this one is big enough already) a script for setting up (or updating) the two lockfiles might be cool. perhaps a generic updater `flutter.mkUpdateScript "<package>";`

The `buildFlutterApplication` derivation will generate and print these if they're missing. I figured that's good enough, though I could build an update script pretty easily if need be.
