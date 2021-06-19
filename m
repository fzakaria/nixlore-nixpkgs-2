From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sat, 19 Jun 2021 04:18:34 +0000
Message-ID: <97365.rc654745389@nixpkgs.nixlore.dev>
In-Reply-To: <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r654745389
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25161,6 +25161,8 @@ in
>  
>    protonmail-bridge = callPackage ../applications/networking/protonmail-bridge { };
>  
> +  protege = callPackage ../applications/science/logic/protege { };

I am not sure if Protege should be lumped together with things like theorem provers, and it's more of a development/content creation tool than a scientific instrument. The base application doesn't even include a reasoner, for instance.

But this is just a matter of opinions.
