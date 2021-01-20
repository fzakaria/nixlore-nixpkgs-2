From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] containerpilot: init at 3.9.0pre
Date: Wed, 20 Jan 2021 18:53:54 +0000
Message-ID: <110177.rc561198745@nixpkgs.nixlore.dev>
In-Reply-To: <110177.patch.3c02d069321a@nixpkgs.nixlore.dev>
References: <110177@nixpkgs.nixlore.dev> <110177.patch.3c02d069321a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110177#discussion_r561198745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/containerpilot/default.nix b/pkgs/applications/networking/cluster/containerpilot/default.nix
> @@ -0,0 +1,24 @@
> +{ buildGoPackage, fetchFromGitHub }:

```suggestion
{ lib, buildGoPackage, fetchFromGitHub }:
```
