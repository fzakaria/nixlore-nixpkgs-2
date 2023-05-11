From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Thu, 11 May 2023 19:20:03 +0000
Message-ID: <231062.rc1191596970@nixpkgs.nixlore.dev>
In-Reply-To: <231062.rc1190986562@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.rc1190986562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1191596970
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -3,67 +3,114 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "espanso";
> -  version = "0.7.3";
> +  version = "2.1.8";
>  
>    src = fetchFromGitHub {
> -    owner = "federico-terzi";
> +    owner = "espanso";

It's the same value, but semantically different. At least that is my reason for disliking that pattern.
