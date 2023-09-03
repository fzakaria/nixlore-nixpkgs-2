From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] anbox: unbreak
Date: Sun, 03 Sep 2023 23:04:14 +0000
Message-ID: <253146.rc1314330355@nixpkgs.nixlore.dev>
In-Reply-To: <253146@nixpkgs.nixlore.dev>
References: <253146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253146#discussion_r1314330355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4128,6 +4128,8 @@ with pkgs;
>      protobuf = protobuf3_21;
>    };
>  
> +  anbox-postmarketos-image = callPackage ../os-specific/linux/anbox/postmarketos-image.nix { };

Since this is only used for tests we should probably move it to passthru.
