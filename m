From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Sun, 13 Mar 2022 22:51:23 +0000
Message-ID: <163924.c1066198684@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1066198684
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you see a value in modifying derivations to not use autoPatchelfHook on darwin, then it must fail loudly when not fixed

Well, it already fails quite loudly. That's what I'm trying to fix here:

![Bildschirmfoto von 2022-03-13 23-01-59](https://user-images.githubusercontent.com/23431373/158082589-b301e15d-411b-4a61-ac4b-469b348ddd74.png)

I guess nobody bothered with testing that PR on Darwin, so it wasn't noticed.
