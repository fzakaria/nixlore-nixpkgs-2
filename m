From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: 0.6pre7 -> 0.6.pre8
Date: Wed, 23 Aug 2023 07:53:29 +0000
Message-ID: <250293.c1689465583@nixpkgs.nixlore.dev>
In-Reply-To: <250293@nixpkgs.nixlore.dev>
References: <250293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250293#issuecomment-1689465583
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am once again asking why the hell backports aren't the default.

Because `stable` is supposed to not have the version of every package change all the time, so it is stable? I certainly don't want the version of every package to change on my stable system… That, and I really don't see the point in playing upstream's year-long pre-release game and backporting every new `0.6preX` release, as if they only provided critical bugfixes and not new features or other changes. If these were using semantic versioning and only providing patches, then I wouldn't mind backporting them… :confused:

![image](https://github.com/NixOS/nixpkgs/assets/23431373/b122b02f-19e7-4395-b54a-8d15382efb4f)

If you always want the newest version of the package, using `nixos-unstable` would be the more logical choice. Either system-wide, or just for this package.
