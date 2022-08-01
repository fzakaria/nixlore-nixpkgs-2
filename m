From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 22:54:20 +0000
Message-ID: <181723.rc934977719@nixpkgs.nixlore.dev>
In-Reply-To: <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.patch.73570ddb89ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934977719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      gitRev = "v${version}";
> +      gitDesc = "v${version}";
> +      gitBranch = "v${version}";
> +      gitId = "v${version}"; # displayed as version number
> +
> +      versionMajor = builtins.elemAt (builtins.splitVersion version) 0;
> +      versionMinor = builtins.elemAt (builtins.splitVersion version) 1;
> +      versionPatch = builtins.elemAt (builtins.splitVersion version) 2;

Use lib.versions for this
