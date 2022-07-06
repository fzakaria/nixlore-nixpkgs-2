From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adl: init at 3.0.1
Date: Wed, 06 Jul 2022 20:04:54 +0000
Message-ID: <179942.rc915211643@nixpkgs.nixlore.dev>
In-Reply-To: <179942.rc915195589@nixpkgs.nixlore.dev>
References: <179942@nixpkgs.nixlore.dev> <179942.rc915195589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179942#discussion_r915211643
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1038,6 +1038,8 @@ with pkgs;
>      stdenv = gcc10StdenvCompat;
>    };
>  
> +  adl = callPackage ../applications/video/adl { };

Sorry, I didn't notice I did that...
