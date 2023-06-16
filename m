From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {guacamole-server,guacamole-client}: init at 1.5.2
Date: Fri, 16 Jun 2023 08:40:57 +0000
Message-ID: <237824.rc1231963341@nixpkgs.nixlore.dev>
In-Reply-To: <237824.rc1231557425@nixpkgs.nixlore.dev>
References: <237824@nixpkgs.nixlore.dev> <237824.rc1231557425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237824#discussion_r1231963341
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31260,6 +31260,10 @@ with pkgs;
>  
>    gtkpod = callPackage ../applications/audio/gtkpod { };
>  
> +  guacamole-client = callPackage ../servers/guacamole-client { };

Ah ? What do you have in mind?
