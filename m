From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Wed, 06 Jul 2022 19:49:53 +0000
Message-ID: <179893.rc915200703@nixpkgs.nixlore.dev>
In-Reply-To: <179893.patch.9104b29c39ce@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev> <179893.patch.9104b29c39ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#discussion_r915200703
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22769,6 +22769,8 @@ with pkgs;
>  
>    radicle-upstream = callPackage ../applications/version-management/git-and-tools/radicle-upstream {};
>  
> +  radioboat = callPackage ../applications/audio/radioboat { };

`radioboat` was added to the `SERVERS` section instead of `APPLICATIONS`.
