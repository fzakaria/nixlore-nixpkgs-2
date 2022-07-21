From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdigidocpp: 3.14.8 -> 3.14.10
Date: Thu, 21 Jul 2022 13:26:32 +0000
Message-ID: <182338.rc926674067@nixpkgs.nixlore.dev>
In-Reply-To: <182338.patch.3a3cfc0d66d0@nixpkgs.nixlore.dev>
References: <182338@nixpkgs.nixlore.dev> <182338.patch.3a3cfc0d66d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182338#discussion_r926674067
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -2,26 +2,14 @@
> [...]
> -  version = "3.14.8";
> +  version = "3.14.10";
>    pname = "libdigidocpp";
>  
>    src = fetchurl {
>       url = "https://github.com/open-eid/libdigidocpp/releases/download/v${version}/libdigidocpp-${version}.tar.gz";
> -     sha256 = "sha256-U5i5IAyJF4359q6M6mQemEuG7+inPYIXqLy8GHv4dkg=";
> +     sha256 = "sha256-n/+R4ho1Qcft3YSKE12oxZjbFHAsUDwoLFNuk5GXf5c=";

```suggestion
     hash = "sha256-n/+R4ho1Qcft3YSKE12oxZjbFHAsUDwoLFNuk5GXf5c=";
```
