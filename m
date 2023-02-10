From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 22:14:16 +0000
Message-ID: <211615.rc1103305173@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.cda01d18e1d8@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.cda01d18e1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103305173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
> @@ -13,23 +12,18 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "pappl";
> -  version = "1.1.0";
> +
> +  # Also update the meta.changelog entry if you change the version
> +  # (it changes for every release)

```suggestion
```
The purpose of meta.changelog is to display the correct changelog when auto updating. So it doesn't make much sense to update it manually for every release.
