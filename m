From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itchiodl: init at 2.1.2
Date: Sat, 28 Jan 2023 00:50:53 +0000
Message-ID: <212632.rc1089572994@nixpkgs.nixlore.dev>
In-Reply-To: <212632.patch.99deccdceca7@nixpkgs.nixlore.dev>
References: <212632@nixpkgs.nixlore.dev> <212632.patch.99deccdceca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212632#discussion_r1089572994
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3248,6 +3248,8 @@ with pkgs;
>  
>    itch = callPackage ../games/itch {};
>  
> +  itchiodl = callPackage ../games/itchiodl { };

Is a download tool a, game? Anyway these categories just make no sense sometimes.
