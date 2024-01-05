From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Fri, 05 Jan 2024 12:30:40 +0000
Message-ID: <259629.rc1442817979@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.54797bb5781d@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.54797bb5781d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1442817979
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrokdecode/default.nix b/pkgs/development/tools/libsigrokdecode/default.nix
> @@ -1,19 +1,15 @@
> [...]
> -  version = "0.5.3";
> +  version = "unstable-2023-10-23";
>  
> -  src = fetchurl {
> -    url = "https://sigrok.org/download/source/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "1h1zi1kpsgf6j2z8j8hjpv1q7n49i3fhqjn8i178rka3cym18265";
> +  src = fetchgit {
> +    url = "git://sigrok.org/${pname}/";

```suggestion
    url = "git://sigrok.org/libsigrokdecode/";
```
