From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enyo-launcher: 2.0.2 -> 2.0.5, renamed from enyo-doom
Date: Sat, 10 Sep 2022 00:21:36 +0000
Message-ID: <188557.rc967550363@nixpkgs.nixlore.dev>
In-Reply-To: <188557.patch.f0de0cf811e0@nixpkgs.nixlore.dev>
References: <188557@nixpkgs.nixlore.dev> <188557.patch.f0de0cf811e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188557#discussion_r967550363
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -394,6 +394,7 @@ mapAliases ({
>    encryptr = throw "encryptr was removed because it reached end of life"; # Added 2022-02-06
>    envdir = throw "envdir has been dropped due to the lack of maintenance from upstream since 2018"; # Added 2022-06-03
>    envelope = throw "envelope has been removed from nixpkgs, as it was unmaintained"; # Added 2021-08-05
> +  enyo-doom = enyo-launcher; # Added 9/9/2022

Nit: `Added 2022-09-09`
