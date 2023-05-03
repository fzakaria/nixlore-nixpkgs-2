From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarsi: init at 0.1.0
Date: Wed, 03 May 2023 20:05:58 +0000
Message-ID: <227619.rc1184202845@nixpkgs.nixlore.dev>
In-Reply-To: <227619.patch.cbf6ac668208@nixpkgs.nixlore.dev>
References: <227619@nixpkgs.nixlore.dev> <227619.patch.cbf6ac668208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227619#discussion_r1184202845
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40060,4 +40060,6 @@ with pkgs;
>    zf = callPackage ../tools/misc/zf { };
>  
>    isolate = callPackage ../tools/security/isolate { };
> +
> +  yarsi = callPackage ../tools/misc/yarsi { };

Merge this commit with the other.
