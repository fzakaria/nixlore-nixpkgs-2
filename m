From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: disable line-clearing with TERM=dumb
Date: Tue, 05 Jul 2022 10:55:04 +0000
Message-ID: <179027.c1174922459@nixpkgs.nixlore.dev>
In-Reply-To: <179027@nixpkgs.nixlore.dev>
References: <179027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179027#issuecomment-1174922459
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also when building ninja

```
building
bootstrapping ninja...
wrote build.ninja.
bootstrap complete.  rebuilding...
[36/36] LINK ninjainja.a.oKKx.o
installing
```

the 36 lines are line-cleared into one line
