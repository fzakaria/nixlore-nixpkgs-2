From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-corporal: init at 2.0.1
Date: Sun, 17 Jan 2021 23:28:53 +0000
Message-ID: <99074.rc559255720@nixpkgs.nixlore.dev>
In-Reply-To: <99074.patch.08f9638caa00@nixpkgs.nixlore.dev>
References: <99074@nixpkgs.nixlore.dev> <99074.patch.08f9638caa00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99074#discussion_r559255720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-corporal/default.nix b/pkgs/servers/matrix-corporal/default.nix
> @@ -0,0 +1,26 @@
> +{lib, fetchFromGitHub, buildGoModule }:

```suggestion
{ lib, fetchFromGitHub, buildGoModule }:
```
