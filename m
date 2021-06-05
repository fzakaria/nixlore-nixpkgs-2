From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrctl: init at 0.2.1
Date: Sat, 05 Jun 2021 21:30:24 +0000
Message-ID: <125579.c855298311@nixpkgs.nixlore.dev>
In-Reply-To: <125579@nixpkgs.nixlore.dev>
References: <125579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125579#issuecomment-855298311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do something like 

https://github.com/NixOS/nixpkgs/blob/a74c1d6458ed9873ffba7aac80b6e500dc28e188/pkgs/development/libraries/mapbox-gl-native/default.nix#L48

```
NIX_CFLAGS_COMPILE = "-Wno-error=type-limits";
```
