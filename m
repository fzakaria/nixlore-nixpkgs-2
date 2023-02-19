From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozwire: 0.8.0 -> 0.8.1
Date: Sun, 19 Feb 2023 20:38:54 +0000
Message-ID: <217054.c1436087510@nixpkgs.nixlore.dev>
In-Reply-To: <217054@nixpkgs.nixlore.dev>
References: <217054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217054#issuecomment-1436087510
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails with `= note: ld: framework not found CoreServices` for me. I've not managed to add CoreServices though.

When I try I get the following error:

```
error: Function called without required argument "CoreServices" at /Users/nils/Documents/git/nixpkgs/pkgs/tools/networking/mozwire/default.nix:6
```
