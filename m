From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonk: init at 0.3.2
Date: Sun, 06 Aug 2023 11:34:28 +0000
Message-ID: <194560.rc1285200215@nixpkgs.nixlore.dev>
In-Reply-To: <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
References: <194560@nixpkgs.nixlore.dev> <194560.patch.75c8b4cf2889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194560#discussion_r1285200215
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4324,6 +4324,8 @@ with pkgs;
>  
>    bottom-rs = callPackage ../tools/misc/bottom-rs { };
>  
> +  bonk = callPackage ../tools/misc/bonk { };

Please sort the entry.
