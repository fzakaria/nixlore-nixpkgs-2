From: "joachimschmidt557" <joachimschmidt557@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timewarrior: 1.4.2 -> 1.4.3
Date: Wed, 09 Jun 2021 13:23:10 +0000
Message-ID: <126360.rc648296625@nixpkgs.nixlore.dev>
In-Reply-To: <126360.rc648292658@nixpkgs.nixlore.dev>
References: <126360@nixpkgs.nixlore.dev> <126360.rc648292658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126360#discussion_r648296625
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timewarrior/default.nix b/pkgs/applications/misc/timewarrior/default.nix
> @@ -1,18 +1,20 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0qvhpva0hmhybn0c2aajndw5vnxar1jw4pjjajd2k2cr6vax29dw";
> +    sha256 = "00ydikzmxym5jhv6w1ii12a6zw5ighddbzxsw03xg8yabzzfnvzw";
>      fetchSubmodules = true;
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake asciidoctor ];

The man pages now need asciidoctor to generate them. I clarified this in the description :+1: .

https://github.com/GothenburgBitFactory/timewarrior/blob/35dc22c8efa56735225b32da38b47d86fda40759/doc/CMakeLists.txt#L19
