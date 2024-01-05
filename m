From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Fri, 05 Jan 2024 12:30:30 +0000
Message-ID: <259629.rc1442817844@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.1fa018a84fd3@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.1fa018a84fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1442817844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sigrok-cli/default.nix b/pkgs/development/tools/sigrok-cli/default.nix
> @@ -1,22 +1,23 @@
> [...]
> -  version = "0.7.2";
> +  version = "unstable-2023-04-10";
>  
> -  src = fetchurl {
> -    url = "https://sigrok.org/download/source/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-cdBEPzaJe/Vlcy3sIGgw2+oPJ4m2YBzxBTayhtEUCrg=";
> +  src = fetchgit {
> +    url = "git://sigrok.org/${pname}";

```suggestion
    url = "git://sigrok.org/sigrok-cli";
```
