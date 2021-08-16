From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: update version + bugfixes
Date: Mon, 16 Aug 2021 20:29:50 +0000
Message-ID: <134289.rc689838015@nixpkgs.nixlore.dev>
In-Reply-To: <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
References: <134289@nixpkgs.nixlore.dev> <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134289#discussion_r689838015
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -52,7 +52,12 @@ python3Packages.buildPythonApplication rec {
>      dbus-python
>      gst-python
>      liblarch
> -  ] ++ [ steam-run-native ];
> +    patool
> +  ] ++ [
> +    steam-run-native

```suggestion
    steam-run
    cabextract
    wineWowPackages.minimal
```
