From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Thu, 08 Jun 2023 16:25:31 +0000
Message-ID: <233100.rc1223290089@nixpkgs.nixlore.dev>
In-Reply-To: <233100.patch.9a504477dc81@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.patch.9a504477dc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1223290089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pyload-ng/default.nix b/pkgs/applications/networking/pyload-ng/default.nix
> @@ -0,0 +1,54 @@
> +{ lib, python3 }:

```suggestion
{ lib, fetchPypi, python3 }:
```
