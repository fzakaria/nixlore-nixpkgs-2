From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomacro: init at 2.7
Date: Sun, 31 Jan 2021 16:43:41 +0000
Message-ID: <111405.rc567452043@nixpkgs.nixlore.dev>
In-Reply-To: <111405.patch.be212428d381@nixpkgs.nixlore.dev>
References: <111405@nixpkgs.nixlore.dev> <111405.patch.be212428d381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111405#discussion_r567452043
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomacro/default.nix b/pkgs/development/tools/gomacro/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "gomacro";

If you're using a commit instead of a tag, then the name must have an unstable suffix.


```suggestion
  pname = "gomacro-unstable";
```
