From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Wed, 16 Jun 2021 17:36:13 +0000
Message-ID: <116181.rc652906243@nixpkgs.nixlore.dev>
In-Reply-To: <116181.rc652902525@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.rc652902525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r652906243
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25164,6 +25164,10 @@ in
>  
>    magnetico = callPackage ../applications/networking/p2p/magnetico { };
>  
> +  mastodon-archive = callPackage ../tools/backup/mastodon-archive {
> +    python = python3;
> +  };

Done
