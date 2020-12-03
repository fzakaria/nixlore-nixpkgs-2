From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shattered-pixel-dungeon: 0.8.2d -> 0.9.0b
Date: Thu, 03 Dec 2020 15:16:14 +0000
Message-ID: <99885.c738070682@nixpkgs.nixlore.dev>
In-Reply-To: <99885@nixpkgs.nixlore.dev>
References: <99885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99885#issuecomment-738070682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz please fix the eval error

```
37|       # https://github.com/gradle/gradle/issues/4426
38|       ${optionalString stdenv.isDarwin "export TERM=dumb"}
|         ^
39|       gradle --no-daemon desktop:release
undefined variable 'optionalString'
```
