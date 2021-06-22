From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: support cross-compilation
Date: Tue, 22 Jun 2021 00:27:21 +0000
Message-ID: <127722.rc655791699@nixpkgs.nixlore.dev>
In-Reply-To: <127722.patch.c800214a2df9@nixpkgs.nixlore.dev>
References: <127722@nixpkgs.nixlore.dev> <127722.patch.c800214a2df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127722#discussion_r655791699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/xterm/default.nix b/pkgs/applications/terminal-emulators/xterm/default.nix
> @@ -28,7 +34,6 @@ stdenv.mkDerivation rec {
>      pkg-config

```suggestion
```

and fontconfig can most likely also be removed from here.
