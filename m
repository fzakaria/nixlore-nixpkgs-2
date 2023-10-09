From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Mon, 09 Oct 2023 02:34:11 +0000
Message-ID: <259891.c1752269915@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1752269915
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs deprecation warnings

```nix
imports = [
  (lib.mkRenamedOptionModuleWith { sinceRelease = 2311; from = [ "services" "xserver" "layout" ]; to = [ "services" "xserver" "xkb" "layout" ]; })
  (lib.mkRenamedOptionModuleWith { sinceRelease = 2311; from = [ "services" "xserver" "xkbModel" ]; to = [ "services" "xserver" "xkb" "model" ]; })
  (lib.mkRenamedOptionModuleWith { sinceRelease = 2311; from = [ "services" "xserver" "xkbOptions" ]; to = [ "services" "xserver" "xkb" "options" ]; })
  (lib.mkRenamedOptionModuleWith { sinceRelease = 2311; from = [ "services" "xserver" "xkbVariant" ]; to = [ "services" "xserver" "xkb" "variant" ]; })
  (lib.mkRenamedOptionModuleWith { sinceRelease = 2311; from = [ "services" "xserver" "xkbDir" ]; to = [ "services" "xserver" "xkb" "dir" ]; })
];
```
