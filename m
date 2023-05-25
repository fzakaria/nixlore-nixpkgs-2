From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/legit: init
Date: Thu, 25 May 2023 00:11:59 +0000
Message-ID: <233619.rc1204871711@nixpkgs.nixlore.dev>
In-Reply-To: <233619.patch.bb74cd2822a7@nixpkgs.nixlore.dev>
References: <233619@nixpkgs.nixlore.dev> <233619.patch.bb74cd2822a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233619#discussion_r1204871711
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/legit-web/default.nix b/pkgs/applications/version-management/legit-web/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, ...

```suggestion
```

Removing this line causes any problem?
