From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Thu, 03 Sep 2020 05:16:00 +0000
Message-ID: <96987.rc482709169@nixpkgs.nixlore.dev>
In-Reply-To: <96987.patch.9d39bd3e003f@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev> <96987.patch.9d39bd3e003f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#discussion_r482709169
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sofia-sip/default.nix b/pkgs/development/libraries/sofia-sip/default.nix
> @@ -1,19 +1,22 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/sofia-sip/${name}.tar.gz";
> -    sha256 = "10bwsdfijpbk9ahlfpk94kzdapxiahl9mljpgwghvq1630pbq09b";
> +  src = fetchFromGitHub {
> +    owner = "freeswitch";
> +    repo = pname;
> +    rev = "f6f29b483e9c31ce8d3e87419ec3deea8679312d"; # upstream does not seem to believe in tags

Maybe add a comment with the date of the commit so it is easier to check it is in a real upstream branch?
