From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Sun, 22 Jan 2023 23:15:20 +0000
Message-ID: <201574.c1399636874@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1399636874
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to successfully compile the embedded engine completely in Nix. I've got issues with reproduction because of `gclient`'s requirement for having `.git` folders. So I've decided to ditch `gclient` and fake doing what it does. I'll probably have a PR out next month with the essentials for a working Flutter Engine build.
