From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librtlsdr: remove
Date: Mon, 27 Feb 2023 16:34:50 +0000
Message-ID: <216931.c1446656071@nixpkgs.nixlore.dev>
In-Reply-To: <216931@nixpkgs.nixlore.dev>
References: <216931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216931#issuecomment-1446656071
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks eval when aliases are not allowed:
```
error: Function called without required argument "librtlsdr" at pkgs/applications/radio/guglielmo/default.nix:3
```
