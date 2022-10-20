From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Thu, 20 Oct 2022 00:03:18 +0000
Message-ID: <196290.rc1000028696@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc998761502@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc998761502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1000028696
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -56,13 +56,13 @@
> [...]
> +  version = "7.0";
>  
>    # don't fetch releases from the GitHub mirror, they are broken
>    src = fetchgit {
>      url = "git://git.ardour.org/ardour/ardour.git";
>      rev = version;
> -    sha256 = "0vlcbd70y0an881zv87kc3akmaiz4w7whsy3yaiiqqjww35jg1mm";
> +    sha256 = "CCwkXRNiVnrlxUn3QEt2e/w9aGdzZJ306O9/1ERj7/c=";

I've gone for the more generic version in 75036b02dab. Thank you for explaining it so clearly and giving some background on where the ecosystem is moving :)
