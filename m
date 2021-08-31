From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Tue, 31 Aug 2021 16:01:56 +0000
Message-ID: <135948.rc699468621@nixpkgs.nixlore.dev>
In-Reply-To: <135948.rc699462945@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev> <135948.rc699462945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#discussion_r699468621
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protonup/default.nix b/pkgs/tools/package-management/protonup/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, pythonOlder, fetchPypi, requests, configparser, pytest }:

```bash
nix run -f https://github.com/jtojnar/nixpkgs-hammering/archive/master.tar.gz -c nixpkgs-hammer [pkg_name]
```

can help to identify issues. This is what the bot [did](https://github.com/NixOS/nixpkgs/pull/135948#issuecomment-907534081).
