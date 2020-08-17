From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openambit: init at 0.5
Date: Mon, 17 Aug 2020 20:00:04 +0000
Message-ID: <95706.rc471742931@nixpkgs.nixlore.dev>
In-Reply-To: <95706.patch.fa2c4ffc2689@nixpkgs.nixlore.dev>
References: <95706@nixpkgs.nixlore.dev> <95706.patch.fa2c4ffc2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95706#discussion_r471742931
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openambit/default.nix b/pkgs/applications/misc/openambit/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv

```suggestion
{ lib
, mkDerivation
```
