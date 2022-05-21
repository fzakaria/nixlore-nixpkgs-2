From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apko: init at 0.3.3
Date: Sat, 21 May 2022 12:03:28 +0000
Message-ID: <169312.rc878688094@nixpkgs.nixlore.dev>
In-Reply-To: <169312.rc856550163@nixpkgs.nixlore.dev>
References: <169312@nixpkgs.nixlore.dev> <169312.rc856550163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169312#discussion_r878688094
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -219,6 +219,8 @@ with pkgs;
>  
>    fission = callPackage ../development/tools/fission { };
>  
> +  apko = callPackage ../development/tools/apko { };

I added apko further down than `astrolog` which I don't think is build support. There's a lot of other random stuff there. Frankly all-packages is a massive mess.
I just put apko in the first large chunk of `a` prefixed packages I found
