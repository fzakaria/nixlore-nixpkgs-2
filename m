From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macs2: init at 2.2.6
Date: Sun, 09 Aug 2026 19:51:52 +0000
Message-ID: <118610.rc3745031844@nixpkgs.nixlore.dev>
In-Reply-To: <118610.patch.b7763a828730@nixpkgs.nixlore.dev>
References: <118610@nixpkgs.nixlore.dev> <118610.patch.b7763a828730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118610#discussion_r3745031844
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/MACS2/default.nix b/pkgs/applications/science/biology/MACS2/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, python3, fetchurl }:
> +
> +python3.pkgs.buildPythonPackage rec {

```suggestion
python3.pkgs.buildPythonApplication rec {
```
