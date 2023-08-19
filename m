From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calcurse: 4.8.0 -> 4.8.1
Date: Sat, 19 Aug 2023 21:24:01 +0000
Message-ID: <249586.rc1299269720@nixpkgs.nixlore.dev>
In-Reply-To: <249586.patch.a27d23aa3b2e@nixpkgs.nixlore.dev>
References: <249586@nixpkgs.nixlore.dev> <249586.patch.a27d23aa3b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249586#discussion_r1299269720
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calcurse/default.nix b/pkgs/applications/misc/calcurse/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "calcurse";
> -  version = "4.8.0";
> +  version = "4.8.1";
>  
>    src = fetchurl {
>      url = "https://calcurse.org/files/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-SKc2ZmzEtrUwEtc7OqcBUsGLQebHtIB/qw8WjWRa4yw=";
> +    sha256 = "sha256-2GuzcBT9abjYPMuQSsl5xrjd9Z7j28gPWidFJeTVgwo=";

```suggestion
    hash = "sha256-2GuzcBT9abjYPMuQSsl5xrjd9Z7j28gPWidFJeTVgwo=";
```
