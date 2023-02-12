From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small fixups
Date: Sun, 12 Feb 2023 23:53:26 +0000
Message-ID: <215860.rc1103899439@nixpkgs.nixlore.dev>
In-Reply-To: <215860.patch.9937c807887d@nixpkgs.nixlore.dev>
References: <215860@nixpkgs.nixlore.dev> <215860.patch.9937c807887d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215860#discussion_r1103899439
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irr1/default.nix b/pkgs/development/libraries/irr1/default.nix
> @@ -4,25 +4,25 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>  
>    meta = {
> -    description = "A DSP IIR realtime filter library written in C++";
> -    downloadPage = "https://github.com/berndporr/iir1";
>      homepage = "http://berndporr.github.io/iir1/";
> +    description = "A DSP IIR realtime filter library written in C++";

Why is the order changed in this way?
