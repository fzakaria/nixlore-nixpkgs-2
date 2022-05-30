From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authy: 2.1.0 -> 2.2.0
Date: Mon, 30 May 2022 18:40:51 +0000
Message-ID: <175206.c1141407719@nixpkgs.nixlore.dev>
In-Reply-To: <175206@nixpkgs.nixlore.dev>
References: <175206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175206#issuecomment-1141407719
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to clean things up some more, by copying only the minimum amount of stuff needed, and it still works for me.

Before
```
/nix/store/v9fl3zmr0j26qj5id93vf6y4n9gfp3sd-authy-2.2.0 $ du -h
5.9M	./swiftshader
8.0K	./bin
8.4M	./resources
8.0M	./locales
648K	./lib/x86_64-linux-gnu
652K	./lib
4.0K	./share/pixmaps/apps
52K	./share/pixmaps
8.0K	./share/applications
64K	./share
39M	.
```

After:

```
/nix/store/3dlpxj10ysaq86vkm02hhg9d89kq5fhd-authy-2.2.0 $ du -h
8.0K	./bin
8.4M	./resources
8.0M	./locales
4.0K	./share/pixmaps/apps
52K	./share/pixmaps
8.0K	./share/applications
64K	./share
22M	.
```

And for reference:

```
/nix/store/n7zn9zsmfcbv8c9rsjnfml3xc4zcpmwq-authy-2.1.0 $ du -h
20M	./swiftshader
8.0K	./bin
40M	./resources
5.5M	./locales
648K	./lib/x86_64-linux-gnu
12M	./lib
4.0K	./share/pixmaps/apps
52K	./share/pixmaps
8.0K	./share/applications
64K	./share
207M	.
```
