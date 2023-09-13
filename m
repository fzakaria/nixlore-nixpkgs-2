From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-23.05] curl: apply patch for CVE-2023-38039
Date: Wed, 13 Sep 2023 23:57:39 +0000
Message-ID: <254962.rc1325180737@nixpkgs.nixlore.dev>
In-Reply-To: <254962.patch.52d2d1a2c656@nixpkgs.nixlore.dev>
References: <254962@nixpkgs.nixlore.dev> <254962.patch.52d2d1a2c656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254962#discussion_r1325180737
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -62,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      # Affected versions: 7.84.0 to and including 8.1.2
>      ./CVE-2023-32001.patch
> +
> +    # Affected versions: 7.84.0 to and including 8.1.2

The range is off.

> Affected versions: libcurl [7.84.0](https://curl.se/docs/vuln-7.84.0.html) to and including [8.2.1](https://curl.se/docs/vuln-8.2.1.html)

It is probably preferable to reference https://curl.se/docs/CVE-2023-38039.html instead.
