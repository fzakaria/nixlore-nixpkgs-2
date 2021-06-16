From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 18:03:33 +0000
Message-ID: <116181.rc652928050@nixpkgs.nixlore.dev>
In-Reply-To: <116181.patch.0af0d5c5c329@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.patch.0af0d5c5c329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652928050
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mastodon-archive/default.nix b/pkgs/tools/backup/mastodon-archive/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

One final thing:
```suggestion
python3.pkgs.buildPythonApplication rec {
```
