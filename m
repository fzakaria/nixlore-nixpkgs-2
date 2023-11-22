From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Flutter renderer: No available configurations for the given pixel format
Date: Wed, 22 Nov 2023 01:02:39 +0000
Message-ID: <248097.c1821928746@nixpkgs.nixlore.dev>
In-Reply-To: <248097@nixpkgs.nixlore.dev>
References: <248097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248097#issuecomment-1821928746
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have same issue on ubuntu
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-36-generic, Ubuntu, 23.04 (Lunar Lobster), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `not found`
```
nixpkgs in flake: github:NixOS/nixpkgs/3ba7bebb0e27379eeeaef0a5c871bc560684e966
```
Flutter 3.10.5 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 796c8ef792 (5 months ago) • 2023-06-13 15:51:02 -0700
Engine • revision 45f6e00911
Tools • Dart 3.0.5 • DevTools 2.23.1
```
