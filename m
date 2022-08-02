From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 5.7 -> 5.8
Date: Tue, 02 Aug 2022 23:30:40 +0000
Message-ID: <184274.c1203317949@nixpkgs.nixlore.dev>
In-Reply-To: <184274@nixpkgs.nixlore.dev>
References: <184274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184274#issuecomment-1203317949
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package sets
```nix
platforms = jre.meta.platforms;
```
and `jre.meta.platforms` evaluates to
```nix
[ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" ]
```
