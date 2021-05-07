From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kile-wl: add meta.mainProgram
Date: Fri, 07 May 2021 20:07:26 +0000
Message-ID: <122021.c834742448@nixpkgs.nixlore.dev>
In-Reply-To: <122021@nixpkgs.nixlore.dev>
References: <122021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122021#issuecomment-834742448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pname` is IIRC an implementation detail of `nixpkgs` and `name` is the attribute exposed via the `builtins.derivation` primitive, hence the issue.

But unless I'm missing something, this isn't needed on every package you just touched, e.g. `exa`:

```
→ nix run nixpkgs#exa
COPYING      doc        lib          nixos  README.md  result-1    result-doc       vde1.ctl
default.nix  flake.nix  maintainers  pkgs   result     result-dev  result-terminfo
```
