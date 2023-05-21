From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra,ghidra-bin: update to 10.3
Date: Sun, 21 May 2023 14:45:36 +0000
Message-ID: <232882.rc1199779750@nixpkgs.nixlore.dev>
In-Reply-To: <232882.patch.30ff366f77c8@nixpkgs.nixlore.dev>
References: <232882@nixpkgs.nixlore.dev> <232882.patch.30ff366f77c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232882#discussion_r1199779750
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
> @@ -12,20 +12,20 @@
> [...]
> +  version = "10.3";
>  
>    src = fetchFromGitHub {
>      owner = "NationalSecurityAgency";
>      repo = "Ghidra";
>      rev = "Ghidra_${version}_build";
> -    sha256 = "sha256-YhjKRlFlF89H05NsTS69SB108rNiiWijvZZY9fR+Ebc=";
> +    sha256 = "sha256-v3XP+4fwjPzt/OOxX27L0twXw8T1Y94hgP4A5Ukol5I=";

please use hash
