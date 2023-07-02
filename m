From: "JasmineLowen" <JasmineLowen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.40.2_=E2=86=92_2.40.3?=
Date: Sun, 02 Jul 2023 08:25:58 +0000
Message-ID: <240652.c1616443682@nixpkgs.nixlore.dev>
In-Reply-To: <240652@nixpkgs.nixlore.dev>
References: <240652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240652#issuecomment-1616443682
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobby285271 @jtojnar Just letting you know since I'm not sure if there are any implications on the broader user base. Feel free to ignore this if I'm too dramatic.

I'm currently trying to update my system and this new version of webkitgtk is eating up all of my 16 gigs of RAM and then floods my swap completely which effectively crashes my pc.

It's probably an upstream issue with the new version of the package since a few days ago everything built fine.

To be more precise it begins to fill the RAM in the cmake build step [2016/6819] when it starts to build JavaScriptCore related things.

edit:

Additional infos: I'm on NixOS and I'm not sure which packages are depending on this package here
