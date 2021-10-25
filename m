From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_17: init at 1.17.1
Date: Mon, 25 Oct 2021 09:11:47 +0000
Message-ID: <127519.rc735406094@nixpkgs.nixlore.dev>
In-Reply-To: <127519.patch.28bc3d396f5f@nixpkgs.nixlore.dev>
References: <127519@nixpkgs.nixlore.dev> <127519.patch.28bc3d396f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127519#discussion_r735406094
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19158,6 +19174,15 @@ in
>    buildGo116Module = callPackage ../development/go-modules/generic {
>      go = buildPackages.go_1_16;
>    };
> +  # go_1_17 has go module changes which may not be portable
> +  # across different go versions and/or platforms,

Can you elaborate what implications this has on things we're trying to build with `buildGo117Module`?
