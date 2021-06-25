From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Fri, 25 Jun 2021 15:06:34 +0000
Message-ID: <127151.c868565857@nixpkgs.nixlore.dev>
In-Reply-To: <127151@nixpkgs.nixlore.dev>
References: <127151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127151#issuecomment-868565857
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] With `environment.noXlibs = true;` the `gtk3` build gets broken with:
```
  Run-time dependency cairo-xlib found: NO (tried pkgconfig)
  
  meson.build:521:97: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig
```
That is a (future) channel blocker, via the `simple` test using `imports = [ ../modules/profiles/minimal.nix ];`

EDIT: I can't see any change that might've triggered this.
