From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air: init at 1.15.1
Date: Wed, 24 Feb 2021 08:03:23 +0000
Message-ID: <114201.rc581732176@nixpkgs.nixlore.dev>
In-Reply-To: <114201.patch.c411077ef6cf@nixpkgs.nixlore.dev>
References: <114201@nixpkgs.nixlore.dev> <114201.patch.c411077ef6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114201#discussion_r581732176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/air/default.nix b/pkgs/development/tools/air/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "air";
> +  version = "1.15.1";
> +
> +  src = pkgs.fetchFromGitHub {

```suggestion
  src = fetchFromGitHub {
```
