From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustypaste{,-cli}: update
Date: Sat, 01 Jul 2023 21:20:11 +0000
Message-ID: <240906.rc1248981817@nixpkgs.nixlore.dev>
In-Reply-To: <240906.patch.7f83fd6f0e69@nixpkgs.nixlore.dev>
References: <240906@nixpkgs.nixlore.dev> <240906.patch.7f83fd6f0e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240906#discussion_r1248981817
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rustypaste/default.nix b/pkgs/servers/rustypaste/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.11.1";
>  
>    src = fetchFromGitHub {
>      owner = "orhun";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-WLuMG9gC2kSdyrYa0CNnInjetXph0OL/Jmjskih4tuw=";
> +    sha256 = "sha256-5yttOaDsWcRCFBzziOW4H1Nrs7/X/pGFlnPNUQRf+w8=";

```suggestion
    hash = "sha256-5yttOaDsWcRCFBzziOW4H1Nrs7/X/pGFlnPNUQRf+w8=";
```
