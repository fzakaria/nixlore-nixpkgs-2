From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 04 Jun 2022 16:19:09 +0000
Message-ID: <175197.rc889586966@nixpkgs.nixlore.dev>
In-Reply-To: <175197.r995929295@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.r995929295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r889586966
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/swaysettings/default.nix b/pkgs/tools/system/swaysettings/default.nix
> @@ -0,0 +1,75 @@
> +{
> +  pkgs,

```suggestion
{ lib
, stdenv
```

No one puts the whole `pkgs` on the scope. Instead, the packages eventually needed are listed on the input set.
