From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] merkaartor: adopt package
Date: Thu, 25 Feb 2021 20:27:56 +0000
Message-ID: <114401.c786182511@nixpkgs.nixlore.dev>
In-Reply-To: <114401@nixpkgs.nixlore.dev>
References: <114401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114401#issuecomment-786182511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114401` at cc064e35 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- merkaartor <https://gist.github.com/fb4afab173b7b3708cb3f40aa10ca803>

  1 suggestion:

- warning: unused-argument

Unused argument: `withLibproxy`.
Near pkgs/applications/misc/merkaartor/default.nix:15:3:
```
   |
15 | , withLibproxy ? false, libproxy
   |   ^
```
