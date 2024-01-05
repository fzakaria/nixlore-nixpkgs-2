From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Fri, 05 Jan 2024 12:30:53 +0000
Message-ID: <259629.rc1442818166@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.02d03612a6a7@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.02d03612a6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1442818166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -19,16 +20,17 @@
> [...]
> -  version = "0.5.2";
> +  version = "unstable-2023-11-21";
>  
> -  src = fetchurl {
> -    url = "https://sigrok.org/download/source/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "0g6fl684bpqm5p2z4j12c62m45j1dircznjina63w392ns81yd2d";
> +  src = fetchgit {
> +    url = "git://sigrok.org/${pname}";

```suggestion
    url = "git://sigrok.org/libsigrok";
```
