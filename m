From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nap: init at 0.1.1
Date: Tue, 22 Nov 2022 07:57:07 +0000
Message-ID: <202261.rc1028980062@nixpkgs.nixlore.dev>
In-Reply-To: <202261.patch.896198cd9f23@nixpkgs.nixlore.dev>
References: <202261@nixpkgs.nixlore.dev> <202261.patch.896198cd9f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202261#discussion_r1028980062
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38089,4 +38089,6 @@ with pkgs;
>    aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
>  
>    widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
> +
> +  nap = callPackage ../development/tools/nap { };

Move this to the `  ### DEVELOPMENT / TOOLS` section, and in that section where the other packages starting with `n` are.
