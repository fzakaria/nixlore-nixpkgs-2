From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowflake: init at 1.1.0
Date: Thu, 21 Oct 2021 21:50:57 +0000
Message-ID: <142367.rc734070266@nixpkgs.nixlore.dev>
In-Reply-To: <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
References: <142367@nixpkgs.nixlore.dev> <142367.patch.cc73b42c4fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142367#discussion_r734070266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchgit, buildGoModule }:
> +buildGoModule rec {
> +  pname = "snowflake";
> +  version = "1.1.0";
> +
> +  src = fetchgit {
> +    url = meta.repositories.git;
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
Does that work?
