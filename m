From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freqtweak: migrate to wxGTK32
Date: Tue, 11 Oct 2022 06:55:00 +0000
Message-ID: <195112.rc991881709@nixpkgs.nixlore.dev>
In-Reply-To: <195112.rc991714112@nixpkgs.nixlore.dev>
References: <195112@nixpkgs.nixlore.dev> <195112.rc991714112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195112#discussion_r991881709
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6635,7 +6635,7 @@ with pkgs;
>    freetube = callPackage ../applications/video/freetube { };
>  
>    freqtweak = callPackage ../applications/audio/freqtweak {
> -    wxGTK = wxGTK31-gtk2;
> +    wxGTK = wxGTK32;

Not really:

```
  nativeBuildInputs = [ autoconf automake pkg-config ];
  buildInputs = [ fftwFloat libjack2 libsigcxx libxml2 wxGTK ];
```
