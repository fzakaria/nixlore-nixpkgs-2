From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura: 4.12 -> 4.13, fix build
Date: Wed, 05 Jan 2022 05:49:56 +0000
Message-ID: <153555.rc778561444@nixpkgs.nixlore.dev>
In-Reply-To: <153555.patch.579b1e4ce641@nixpkgs.nixlore.dev>
References: <153555@nixpkgs.nixlore.dev> <153555.patch.579b1e4ce641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153555#discussion_r778561444
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
> @@ -3,20 +3,20 @@
> [...]
> +  version = "4.13";
>  
>    src = fetchFromGitHub {
>      owner = "Ultimaker";
>      repo = "Cura";
>      rev = version;
> -    sha256 = "sha256-QvX9o1nrYmY6zzPcxl+xD6JTMdphzT/is1SMYrISu4o=";
> +    sha256 = "sha256-qopY532pNudxaqOiEA5z71TP4Ckp69fZQbK1rghS3JY=";

This is the sha256 for https://github.com/Ultimaker/Cura/commit/e6830f024161dee17632e178574530c65b9e1072, `4.13` is actually a branch so I think hash mismatch may happen.
