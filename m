From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Thu, 15 Jun 2023 21:34:09 +0000
Message-ID: <237824.rc1231557425@nixpkgs.nixlore.dev>
In-Reply-To: <237824.patch.a68567c35de8@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.patch.a68567c35de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231557425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31260,6 +31260,10 @@ with pkgs;
>  
>    gtkpod = callPackage ../applications/audio/gtkpod { };
>  
> +  guacamole-client = callPackage ../servers/guacamole-client { };

This should probably be somewhere else
