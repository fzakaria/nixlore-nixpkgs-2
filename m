From: "wackbyte" <wackbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarmac: init at 0.7.0
Date: Sat, 16 Jul 2022 22:02:03 +0000
Message-ID: <181760.rc922725434@nixpkgs.nixlore.dev>
In-Reply-To: <181760.rc922724967@nixpkgs.nixlore.dev>
References: <181760@nixpkgs.nixlore.dev> <181760.rc922724967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181760#discussion_r922725434
X-GitHub-Login: wackbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24327,6 +24327,8 @@ with pkgs;
>      withoutInitTools = true;
>    };
>  
> +  tarmac = callPackage ../development/tools/tarmac { };

Where should I put it?
