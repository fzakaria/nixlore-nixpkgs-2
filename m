From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: add vendorHash
Date: Fri, 29 Jul 2022 14:33:11 +0000
Message-ID: <183520.rc933335695@nixpkgs.nixlore.dev>
In-Reply-To: <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
References: <183520@nixpkgs.nixlore.dev> <183520.patch.4028f94cf58d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183520#discussion_r933335695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -55,11 +58,24 @@
>  with builtins;

```suggestion
with lib;
```
