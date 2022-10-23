From: "shiryel" <shiryel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: init at 4.0-beta3
Date: Sun, 23 Oct 2022 21:33:29 +0000
Message-ID: <196881.rc1002775917@nixpkgs.nixlore.dev>
In-Reply-To: <196881.rc1002723996@nixpkgs.nixlore.dev>
References: <196881@nixpkgs.nixlore.dev> <196881.rc1002723996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196881#discussion_r1002775917
X-GitHub-Login: shiryel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7269,13 +7269,15 @@ with pkgs;
>  
>    gocryptfs = callPackage ../tools/filesystems/gocryptfs { };
>  
> -  godot = callPackage ../development/tools/godot {};
> +  godot_4 = callPackage ../development/tools/godot_4 { };
>  
> -  godot-export-templates = callPackage ../development/tools/godot/export-templates.nix { };
> +  godot = callPackage ../development/tools/godot_3 { };

I think the subdirectory way is better, as the godot 4 variants will differ from godot 3. Also, thanks for the review.
