From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeysnail: init at 0.4.0
Date: Fri, 05 Feb 2021 14:06:30 +0000
Message-ID: <110944.rc570990172@nixpkgs.nixlore.dev>
In-Reply-To: <110944.patch.32ec300db413@nixpkgs.nixlore.dev>
References: <110944@nixpkgs.nixlore.dev> <110944.patch.32ec300db413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110944#discussion_r570990172
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkeysnail/default.nix b/pkgs/tools/X11/xkeysnail/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, python3 }:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
