From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.18 -> 1.0.19
Date: Sat, 17 Dec 2022 20:48:41 +0000
Message-ID: <206591.rc1051481626@nixpkgs.nixlore.dev>
In-Reply-To: <206591.rc1051480117@nixpkgs.nixlore.dev>
References: <206591@nixpkgs.nixlore.dev> <206591.rc1051480117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206591#discussion_r1051481626
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tally/default.nix b/pkgs/development/tools/rust/cargo-tally/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -    sha256 = "sha256-BlWPdZb85XaTGV6ZE3XRVKHJyXimfrezhRyqJVmCFMY=";
> +    sha256 = "sha256-TlHb974Dtmz5qW+4L3BE6GQ3SbkwtIrZxE6FpJrgNdY=";
>    };
>  
> -  cargoSha256 = "sha256-1qtlsItLP8MdxebgktzTr3R4Kq+PBIAiHGaikbQ796E=";
> +  cargoSha256 = "sha256-np1rln9tD+J4s410/Pv4/eKAxyzK8qtLoON86JR1T94=";
>  
>    buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [

the package doesn't seem to build with just `apple_sdk`, should I be overriding the stdenv then?

didn't do any further testing, but `testers.testVersion` succeeds on x86_64-darwin with `apple_sdk_11_0`
