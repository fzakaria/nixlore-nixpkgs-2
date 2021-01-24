From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcb2gcode: init at 2.1.0
Date: Sun, 24 Jan 2021 01:30:38 +0000
Message-ID: <101976.rc563222212@nixpkgs.nixlore.dev>
In-Reply-To: <101976.patch.91efec3c7b70@nixpkgs.nixlore.dev>
References: <101976@nixpkgs.nixlore.dev> <101976.patch.91efec3c7b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101976#discussion_r563222212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2348,6 +2348,8 @@ in
>  
>    pbzx = callPackage ../tools/compression/pbzx { };
>  
> +  pcb2gcode = callPackage ../tools/misc/pcb2gcode {};

```suggestion
  pcb2gcode = callPackage ../tools/misc/pcb2gcode { };
```
