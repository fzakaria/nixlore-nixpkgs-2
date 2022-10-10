From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioextalign: init 1.5.1
Date: Mon, 10 Oct 2022 14:14:50 +0000
Message-ID: <186464.rc991337940@nixpkgs.nixlore.dev>
In-Reply-To: <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
References: <186464@nixpkgs.nixlore.dev> <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186464#discussion_r991337940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-Ext-Align/default.nix b/pkgs/development/perl-modules/Bio-Ext-Align/default.nix
> @@ -0,0 +1,21 @@
> +{ config, lib, pkgs, buildPerlPackage, fetchzip }:
> +
> +buildPerlPackage {
> +  pname = "BioExtAlign";
> +  version = "1.5.1";

```suggestion
  version = "1.5.1";
  outputs = [ "out" "dev" ]; # no "devdoc"
  
```
