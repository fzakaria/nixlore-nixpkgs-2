From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.heatshrink2: init at 0.11.0
Date: Sun, 07 Aug 2022 00:11:55 +0000
Message-ID: <182185.rc939588371@nixpkgs.nixlore.dev>
In-Reply-To: <182185.patch.bd3acb418116@nixpkgs.nixlore.dev>
References: <182185@nixpkgs.nixlore.dev> <182185.patch.bd3acb418116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182185#discussion_r939588371
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +let
> +  pname = "heatshrink2";
> +  version = "0.11.0";
> +
> +in
> +buildPythonPackage {
> +  inherit pname version;

```suggestion
buildPythonPackage rec {
  pname = "heatshrink2";
  version = "0.11.0";
```
