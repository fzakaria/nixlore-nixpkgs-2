From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.15.0 -> 1.15.1
Date: Fri, 21 Jul 2023 16:54:16 +0000
Message-ID: <244679.rc1270890081@nixpkgs.nixlore.dev>
In-Reply-To: <244679.patch.73edb6663a69@nixpkgs.nixlore.dev>
References: <244679@nixpkgs.nixlore.dev> <244679.patch.73edb6663a69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244679#discussion_r1270890081
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
> @@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
>      owner = "dnkl";
>      repo = pname;

Supersandroing a bit:
```suggestion
     repo = "foot";
```
