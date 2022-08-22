From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] solfege: fix build
Date: Mon, 22 Aug 2022 16:49:14 +0000
Message-ID: <187794.rc951665093@nixpkgs.nixlore.dev>
In-Reply-To: <187794.rc951025729@nixpkgs.nixlore.dev>
References: <187794@nixpkgs.nixlore.dev> <187794.rc951025729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187794#discussion_r951665093
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
> @@ -2,15 +2,16 @@
> [...]
>    pname = "solfege";
>    version = "3.23.4";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/solfege/solfege-${version}.tar.gz";
> -    sha256 = "0sc17vf4xz6gy0s0z9ghi68yskikdmyb4gdaxx6imrm40734k8mp";
> +    url = "http://alpha.gnu.org/gnu/solfege/solfege-${version}.tar.gz";
> +    sha256 = "sha256-t6JJxgGk5hpN76o9snxtM07tkYnwpQ808M/8Ttw+gWk=";

Yes indeed, the hash should not change.
Fixed
