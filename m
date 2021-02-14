From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: cosmetical modifications
Date: Sun, 14 Feb 2021 20:30:19 +0000
Message-ID: <113149.c778837210@nixpkgs.nixlore.dev>
In-Reply-To: <113149@nixpkgs.nixlore.dev>
References: <113149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113149#issuecomment-778837210
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113149` at 4d7b43a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calibre <https://gist.github.com/faa33c460187cfc4eb6c8936bdbe6e85>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

`patches` should be a list.
Near pkgs/applications/misc/calibre/default.nix:36:3:
```
   |
36 |   patches = [
   |   ^
```
