From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zk: init at 0.7.0
Date: Wed, 27 Oct 2021 19:13:43 +0000
Message-ID: <143020.rc737770214@nixpkgs.nixlore.dev>
In-Reply-To: <143020.patch.40a464926172@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev> <143020.patch.40a464926172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020#discussion_r737770214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, buildGoModule, icu }:
> +
> +buildGoModule rec {
> +  pname = "zk";
> +  version = "0.7.0";
> +
> +
> +  src = fetchFromGitHub {

```suggestion
  version = "0.7.0";

  src = fetchFromGitHub {
```
