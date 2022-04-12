From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bore-cli: init at 0.2.1
Date: Tue, 12 Apr 2022 14:50:38 +0000
Message-ID: <168061.rc848531202@nixpkgs.nixlore.dev>
In-Reply-To: <168061.patch.c64db264bb87@nixpkgs.nixlore.dev>
References: <168061@nixpkgs.nixlore.dev> <168061.patch.c64db264bb87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168061#discussion_r848531202
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14491,6 +14491,7 @@ with pkgs;
>    libodb = callPackage ../development/libraries/libodb { };
>    libodb-sqlite = callPackage ../development/libraries/libodb-sqlite { };
>    bdep = callPackage ../development/tools/build-managers/build2/bdep.nix { };
> +  bore-cli = callPackage ../tools/networking/bore-cli/default.nix {};

The entries without newlines are usually related in some way, which isn't the case for bore; maybe put it below the block, or some other location with b (the file's a mess)
