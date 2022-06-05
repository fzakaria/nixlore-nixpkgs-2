From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss-glx: fix build
Date: Sun, 05 Jun 2022 19:13:47 +0000
Message-ID: <175287.c1146867999@nixpkgs.nixlore.dev>
In-Reply-To: <175287@nixpkgs.nixlore.dev>
References: <175287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175287#issuecomment-1146867999
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue was in:
``` diff
- rss-glx = callPackage ../misc/screensavers/rss-glx { stdenv = gcc10StdenvCompat; };
+ rss-glx = callPackage ../misc/screensavers/rss-glx { };
```

@risicle All should work now.
