From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Tue, 30 Nov 2021 16:26:20 +0000
Message-ID: <148026.rc759450658@nixpkgs.nixlore.dev>
In-Reply-To: <148026.rc759440494@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev> <148026.rc759440494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#discussion_r759450658
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24072,6 +24072,8 @@ with pkgs;
>  
>    artha = callPackage ../applications/misc/artha { };
>  
> +  athens-beta-bin = callPackage ../applications/misc/athens/beta.nix { };

No, but the sources are available.

I guess that it could be named athens or athens-beta and if someone would manage to build it from source we would just drop the appimage code and use the same name.

For the beta part, 1.0.0 was released 15 days ago, but I'm guessing a good part of the user base would want to use the beta, which has "collaboration support" with a server.

What do you think?
