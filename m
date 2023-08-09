From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history-to-fish: init at 0.3.0
Date: Wed, 09 Aug 2023 05:33:44 +0000
Message-ID: <248086.rc1287969061@nixpkgs.nixlore.dev>
In-Reply-To: <248086.patch.4ebf6f397dc4@nixpkgs.nixlore.dev>
References: <248086@nixpkgs.nixlore.dev> <248086.patch.4ebf6f397dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248086#discussion_r1287969061
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsh-history-to-fish/default.nix b/pkgs/tools/misc/zsh-history-to-fish/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, buildPythonApplication, fetchPypi, click }:
> +
> +buildPythonApplication rec {

```suggestion
python3.pkgs.buildPythonApplication rec {
```
Usually, we import python3 at the top level and use python3.pkgs.
