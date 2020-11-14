From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Bad file descriptor" and "Too many open files"
Date: Sat, 14 Nov 2020 15:01:42 +0000
Message-ID: <101459.c727219521@nixpkgs.nixlore.dev>
In-Reply-To: <101459@nixpkgs.nixlore.dev>
References: <101459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101459#issuecomment-727219521
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar error:

```
error: --- SysError ------------------------------------------------------------------- nix
opening directory '/nix/store/d8sbz0scgbq1mj281cf2nvlwkqhc6h7q-ketcindy.r54074.tar.xz': Too many open files
```
on macOS 11.0 when installing TeXLive with flakes. Is this related?
