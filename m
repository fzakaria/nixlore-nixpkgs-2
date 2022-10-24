From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: init at 4.0-beta3
Date: Mon, 24 Oct 2022 07:49:38 +0000
Message-ID: <196881.rc1002975109@nixpkgs.nixlore.dev>
In-Reply-To: <196881.rc1002723996@nixpkgs.nixlore.dev>
References: <196881@nixpkgs.nixlore.dev> <196881.rc1002723996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196881#discussion_r1002975109
X-GitHub-Login: ners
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

Consider making the directories `godot/godot_3` and `godot/godot_4`.
