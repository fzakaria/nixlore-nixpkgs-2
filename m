From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsave: init at 2.1.2
Date: Wed, 06 Sep 2023 20:27:34 +0000
Message-ID: <168475.rc1317797470@nixpkgs.nixlore.dev>
In-Reply-To: <168475.patch.e85ecaca58a6@nixpkgs.nixlore.dev>
References: <168475@nixpkgs.nixlore.dev> <168475.patch.e85ecaca58a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168475#discussion_r1317797470
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/konsave/default.nix b/pkgs/applications/misc/konsave/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, python3 }:

```suggestion
{ lib, python3, fetchPypi }:
```
